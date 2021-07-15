From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoc: support cross-compilation
Date: Thu, 15 Jul 2021 21:47:07 +0000
Message-ID: <130305.rc670826726@nixpkgs.nixlore.dev>
In-Reply-To: <130305.patch.982d06127188@nixpkgs.nixlore.dev>
References: <130305@nixpkgs.nixlore.dev> <130305.patch.982d06127188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130305#discussion_r670826726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -262,7 +265,12 @@ stdenv.mkDerivation rec {
>          -e "s|^XMLLINT =.*|XMLLINT = '${libxml2.bin}/bin/xmllint'|" \
>          -i a2x.py
>    '') + ''
> -    patchShebangs .
> +    patchShebangs --host .

Can we more specific about the patched files?
