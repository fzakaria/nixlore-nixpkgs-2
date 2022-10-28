From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja-frontend: 0.19.1 -> 0.20.2
Date: Fri, 28 Oct 2022 13:05:30 +0000
Message-ID: <198266.rc1008043718@nixpkgs.nixlore.dev>
In-Reply-To: <198266.rc1008018226@nixpkgs.nixlore.dev>
References: <198266@nixpkgs.nixlore.dev> <198266.rc1008018226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198266#discussion_r1008043718
X-GitHub-Login: kolaente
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

That's... interesting. I'll push a fix.
