From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-gcrypt: init at 0.2.1
Date: Sat, 12 Jun 2021 19:35:50 +0000
Message-ID: <126645.rc650428254@nixpkgs.nixlore.dev>
In-Reply-To: <126645.rc650403193@nixpkgs.nixlore.dev>
References: <126645@nixpkgs.nixlore.dev> <126645.rc650403193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126645#discussion_r650428254
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, texinfo
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-gcrypt";
> +  version = "0.2.1";
> +
> +  src = fetchurl {

I'm not sure. From looking at the interface I think it's Gogs instead. I know Gitea is a Gogs fork but would they be compatible?
