From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Thu, 04 Nov 2021 21:24:38 +0000
Message-ID: <142602.rc743213948@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.e7dbe3bd2017@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.e7dbe3bd2017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r743213948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ gettext perlPackages.perl makeWrapper ]
>      ++ lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
>           docbook_xsl docbook_xml_dtd_45 libxslt ];
> -  buildInputs = [curl openssl zlib expat cpio libiconv]
> +  buildInputs = [curl openssl zlib expat cpio libiconv bash ]

```suggestion
  buildInputs = [ curl openssl zlib expat cpio libiconv bash ]
```
