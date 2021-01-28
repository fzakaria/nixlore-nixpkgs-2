From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Thu, 28 Jan 2021 20:56:15 +0000
Message-ID: <108272.rc566401123@nixpkgs.nixlore.dev>
In-Reply-To: <108272.patch.e9c8aeb86425@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.patch.e9c8aeb86425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r566401123
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -55,13 +55,17 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
>      docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
>    ];
>  
> -  propagatedBuildInputs = with python3Packages; [
> +  propagatedBuildInputs = with python3Packages; ([
>      pyyaml backendPackage jinja2 pygments
>      pypeg2 cssutils pyopengl attrs setuptools

```suggestion
    pyopengl
```
https://github.com/qutebrowser/qutebrowser/blob/master/doc/changelog.asciidoc#v200-2021-01-28
