From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sphinx-markdown-parser: init at 0.2.4
Date: Wed, 21 Apr 2021 23:54:43 +0000
Message-ID: <120115.rc617969482@nixpkgs.nixlore.dev>
In-Reply-To: <120115.patch.03e55dac96d0@nixpkgs.nixlore.dev>
References: <120115@nixpkgs.nixlore.dev> <120115.patch.03e55dac96d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120115#discussion_r617969482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-markdown-parser/default.nix b/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, pyyaml
> +, unify
> +, yapf
> +, python
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx_markdown_parser";

```suggestion
  pname = "sphinx-markdown-parser";
```
