From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Sat, 26 Mar 2022 19:08:19 +0000
Message-ID: <164328.rc835798855@nixpkgs.nixlore.dev>
In-Reply-To: <164328.patch.77e956ef7685@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev> <164328.patch.77e956ef7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#discussion_r835798855
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-xnos/default.nix b/pkgs/development/python-modules/pandoc-xnos/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [ pandocfilters psutil ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pandocxnos" ];
> +
> +  meta = with lib; {
> +    description = "The pandoc-xnos filter suite provides facilities for cross-referencing in markdown documents processed by pandoc.";

```suggestion
    description = "Pandoc filter suite providing facilities for cross-referencing in markdown documents";
```
