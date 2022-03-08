From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook_xml_dtd,docbook_xml_ebnf_dtd,xhtml1: replace name with pname&version
Date: Tue, 08 Mar 2022 11:41:26 +0000
Message-ID: <163137.rc821582855@nixpkgs.nixlore.dev>
In-Reply-To: <163137.patch.94a6a2819334@nixpkgs.nixlore.dev>
References: <163137@nixpkgs.nixlore.dev> <163137.patch.94a6a2819334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163137#discussion_r821582855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/4.5.nix
> @@ -2,12 +2,9 @@
>  
>  import ./generic.nix {
>    inherit lib stdenv unzip findXMLCatalogs;
> -  name = "docbook-xml-4.5";
> +  version = "4.5";
>    src = fetchurl {
>      url = "http://www.docbook.org/xml/4.5/docbook-xml-4.5.zip";

```suggestion
    url = "https://docbook.org/xml/4.5/docbook-xml-4.5.zip";
```
also the version number could be substituted.
