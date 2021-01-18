From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-example: init at 1.0.1
Date: Mon, 18 Jan 2021 14:42:06 +0000
Message-ID: <99348.rc559612997@nixpkgs.nixlore.dev>
In-Reply-To: <99348.patch.1c1aa069272c@nixpkgs.nixlore.dev>
References: <99348@nixpkgs.nixlore.dev> <99348.patch.1c1aa069272c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99348#discussion_r559612997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-example/default.nix b/pkgs/applications/networking/cluster/kubectl-example/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "kubectl plugin for retrieving resource example YAMLs";
> +    homepage = "https://github.com/seredot/kubectl-example";
> +    changelog =
> +      "https://github.com/seredot/kubectl-example/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.bryanasdev000 ];
> +    platforms = platforms.linux;

Should it work on darwin? I think so.
