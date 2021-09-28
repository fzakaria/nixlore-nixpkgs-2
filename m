From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.1 -> 1.3
Date: Tue, 28 Sep 2021 16:13:31 +0000
Message-ID: <139688.rc717738998@nixpkgs.nixlore.dev>
In-Reply-To: <139688.patch.180f7099015a@nixpkgs.nixlore.dev>
References: <139688@nixpkgs.nixlore.dev> <139688.patch.180f7099015a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139688#discussion_r717738998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -34,6 +36,14 @@ python3Packages.buildPythonApplication rec {
> [...]
> +
> +    substituteInPlace Documentation/texi.xsl \
> +      --replace http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd \
> +                ${docbook_xml_dtd_45}/xml/dtd/docbook/docbookx.dtd
> +
> +    cat>stgit/_version.py<<EOF
> +    __version__ = "${version}"
> +    EOF

```suggestion
    cat >stgit/_version.py <<EOF
    __version__ = "${version}"
    EOF
```
