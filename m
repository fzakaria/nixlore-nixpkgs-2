From: "welteki" <welteki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3sup: init at 0.11.3
Date: Sun, 13 Feb 2022 11:26:15 +0000
Message-ID: <159589.rc805320038@nixpkgs.nixlore.dev>
In-Reply-To: <159589.rc805240677@nixpkgs.nixlore.dev>
References: <159589@nixpkgs.nixlore.dev> <159589.rc805240677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159589#discussion_r805320038
X-GitHub-Login: welteki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3sup/default.nix b/pkgs/applications/networking/cluster/k3sup/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alexellis/k3sup";
> +    description = "Bootstrap Kubernetes with k3s over SSH";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ welteki ];
> +    platforms = [

Arm6/7 are included by default but I'm explicitly setting the platforms supported by upstream. Already discussed this once here: https://github.com/NixOS/nixpkgs/pull/145080#issuecomment-967145799
