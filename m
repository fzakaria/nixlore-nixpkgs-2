From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 13:05:00 +0000
Message-ID: <206995.rc1071221825@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071201656@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071201656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071221825
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocdbgapi/default.nix b/pkgs/development/libraries/rocdbgapi/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +, doxygen
> +, graphviz
> +, buildDocs ? true
> +}:
> +
> +let
> +  latex = lib.optionalAttrs buildDocs texlive.combine {
> +    inherit (texlive) scheme-small

Tried, still have to add most of what's there.
