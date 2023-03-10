From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Fri, 10 Mar 2023 21:20:27 +0000
Message-ID: <211829.rc1132900128@nixpkgs.nixlore.dev>
In-Reply-To: <211829.patch.5405af281ee2@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.patch.5405af281ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1132900128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/default.nix b/pkgs/development/python-modules/kikit/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "kikit";
> +  version = "1.2.0";
> +  format = "setuptools";
> +
> +  # Sources via fetchPypi don't contain tests

```suggestion
```
pretty normal and not worth a comment
