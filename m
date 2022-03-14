From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Mon, 14 Mar 2022 17:46:38 +0000
Message-ID: <164132.rc826224709@nixpkgs.nixlore.dev>
In-Reply-To: <164132.patch.6bb8b59f5779@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev> <164132.patch.6bb8b59f5779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#discussion_r826224709
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipfetch/default.nix b/pkgs/tools/networking/ipfetch/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/${pname} \
> +      --prefix PATH : "${depsPath}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Neofetch but for ip adresses";
> +    license = licenses.gpl3Only;

https://github.com/trakBan/ipfetch/issues/4
