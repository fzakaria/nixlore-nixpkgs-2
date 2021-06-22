From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: explain bulk package set updates
Date: Tue, 22 Jun 2021 06:37:32 +0000
Message-ID: <127427.rc655917596@nixpkgs.nixlore.dev>
In-Reply-To: <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
References: <127427@nixpkgs.nixlore.dev> <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127427#discussion_r655917596
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1602,3 +1602,29 @@ The following rules are desired to be respected:
>    If necessary, `pname` has to be given a different value within `fetchPypi`.
>  * Attribute names in `python-packages.nix` should be sorted alphanumerically to
>    avoid merge conflicts and ease locating attributes.
> +
> +## Package set maintenance
> +
> +The whole python package set has alot of packages that does not see regular
> +updates, because they either are a very fragile component in the python

```suggestion
updates, because they either are a very fragile component in the Python
```
