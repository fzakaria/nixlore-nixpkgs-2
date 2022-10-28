From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja-frontend: 0.19.1 -> 0.20.2
Date: Fri, 28 Oct 2022 12:38:03 +0000
Message-ID: <198266.rc1008018226@nixpkgs.nixlore.dev>
In-Reply-To: <198266.patch.2eb3417f757e@nixpkgs.nixlore.dev>
References: <198266@nixpkgs.nixlore.dev> <198266.patch.2eb3417f757e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198266#discussion_r1008018226
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/vikunja/frontend.nix b/pkgs/servers/web-apps/vikunja/frontend.nix
> @@ -2,10 +2,10 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "vikunja-frontend";
> -  version = "0.19.1";
> +  version = "0.20.0";
>    src = fetchurl {
>      url = "https://dl.vikunja.io/frontend/${pname}-${version}.zip";
> -    sha256 = "sha256-Kf55M1m/NBQhgaul/4seDMdPFU8jhgOwTNAzdgVg2OQ=";
> +    sha256 = "sha256-1dZ02kFnOPrT6YfKdo8u3Buc0y9pFAVgb/b2tT+EL3c=";

```
error: hash mismatch in fixed-output derivation '/nix/store/00bqlwycyrjnqrb9lcbkxk7g38ang5y2-vikunja-frontend-0.20.0.zip.drv':
         specified: sha256-1dZ02kFnOPrT6YfKdo8u3Buc0y9pFAVgb/b2tT+EL3c=
            got:    sha256-nguJqMbZOq8XUPe2b9dNYOBJqVCzrvFfQSubcdaXIt8=

```
