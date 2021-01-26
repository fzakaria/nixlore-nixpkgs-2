From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Tue, 26 Jan 2021 08:08:07 +0000
Message-ID: <110832.rc564315328@nixpkgs.nixlore.dev>
In-Reply-To: <110832@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r564315328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/0.8.12.nix b/pkgs/development/python-modules/hg-git/0.8.12.nix
> @@ -0,0 +1,36 @@
> [...]
> +, fetchPypi
> +, dulwich
> +, isPy3k
> +, fetchpatch
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hg-git-{version}";

```suggestion
  pname = "hg-git";
```
