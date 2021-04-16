From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libungif: remove in favour of giflib
Date: Fri, 16 Apr 2021 15:35:25 +0000
Message-ID: <118934.rc614932951@nixpkgs.nixlore.dev>
In-Reply-To: <118934.rc610911190@nixpkgs.nixlore.dev>
References: <118934@nixpkgs.nixlore.dev> <118934.rc610911190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118934#discussion_r614932951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camlimages/4.1.2.nix b/pkgs/development/ocaml-modules/camlimages/4.1.2.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    omake install
> +  '';
> +
> +  meta = with lib; {
> +    branch = "4.0";

glsurf is not using meta.branch anywhere. I wasn't asking about the package but the meta attribute.
