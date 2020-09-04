From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdoc3: init at 0.9.1
Date: Fri, 04 Sep 2020 21:03:28 +0000
Message-ID: <97155.rc483842967@nixpkgs.nixlore.dev>
In-Reply-To: <97155.patch.3e28aad1624b@nixpkgs.nixlore.dev>
References: <97155@nixpkgs.nixlore.dev> <97155.patch.3e28aad1624b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97155#discussion_r483842967
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi,
> +, Mako

```suggestion
{ lib, buildPythonPackage, fetchPypi
, Mako
```
extra comma
