From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sat, 23 Jan 2021 19:21:04 +0000
Message-ID: <110620.rc563189117@nixpkgs.nixlore.dev>
In-Reply-To: <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563189117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xlsx2html/default.nix b/pkgs/development/python-modules/xlsx2html/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, python3Packages, fetchPypi }:

```suggestion
{ lib, pythonPackages, fetchPypi }:
```
This breaks the package on python 3.7, 3.9 and 3.10. ``disabled = isPy27;``
