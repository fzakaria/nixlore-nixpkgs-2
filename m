From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Sat, 26 Mar 2022 19:11:16 +0000
Message-ID: <164328.rc835799276@nixpkgs.nixlore.dev>
In-Reply-To: <164328.patch.0a6a3c0b3375@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev> <164328.patch.0a6a3c0b3375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#discussion_r835799276
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-tablenos/default.nix b/pkgs/tools/misc/pandoc-tablenos/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [ pandoc-xnos ];
> +
> +  # Different pandoc executables are not available
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Pandoc filter for numbering tables and their references.";

```suggestion
    description = "Standalone Pandoc filter from the pandoc-xnos suite for numbering tables and table references";
```
