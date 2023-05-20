From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.py-pdf-parser: init at 0.10.2
Date: Sat, 20 May 2023 22:10:38 +0000
Message-ID: <233084.rc1199666015@nixpkgs.nixlore.dev>
In-Reply-To: <233084.patch.30ffc49b91eb@nixpkgs.nixlore.dev>
References: <233084@nixpkgs.nixlore.dev> <233084.patch.30ffc49b91eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233084#discussion_r1199666015
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-pdf-parser/default.nix b/pkgs/development/python-modules/py-pdf-parser/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "py_pdf_parser"
> +    "py_pdf_parser.loaders"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A tool to help extracting information from structured PDFs";

```suggestion
		changelog = "https://github.com/jstockwin/py-pdf-parser/releases/tag/v${version}";
    description = "A tool to help extracting information from structured PDFs";
```
