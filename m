From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook_xml_dtd,docbook_xml_ebnf_dtd,xhtml1: replace name with pname&version
Date: Tue, 08 Mar 2022 14:36:52 +0000
Message-ID: <163137.rc821724742@nixpkgs.nixlore.dev>
In-Reply-To: <163137.patch.94a6a2819334@nixpkgs.nixlore.dev>
References: <163137@nixpkgs.nixlore.dev> <163137.patch.94a6a2819334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163137#discussion_r821724742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/xhtml1/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "xhtml1-20020801";
> +  pname = "xhtml1";
> +  version = "unstable-2002-08-01";
>  
>    src = fetchurl {
> -    url = "http://www.w3.org/TR/xhtml1/xhtml1.tgz";
> +    url = "https://www.w3.org/TR/xhtml1/xhtml1.tgz";

Just in case we ever need it https://web.archive.org/web/20211212162042/https://www.w3.org/TR/xhtml1/xhtml1.tgz
