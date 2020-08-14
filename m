From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-plantuml-filter: init at 0.1.2
Date: Fri, 14 Aug 2020 20:51:00 +0000
Message-ID: <95143.rc470859073@nixpkgs.nixlore.dev>
In-Reply-To: <95143@nixpkgs.nixlore.dev>
References: <95143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95143#discussion_r470859073
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-plantuml-filter/default.nix b/pkgs/development/python-modules/pandoc-plantuml-filter/default.nix
> @@ -0,0 +1,26 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, pandocfilters
> +, lib
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonApplication rec {
```
