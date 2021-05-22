From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 14:14:20 +0000
Message-ID: <123948.rc637409046@nixpkgs.nixlore.dev>
In-Reply-To: <123948.patch.d026185c79ee@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.patch.d026185c79ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637409046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metakernel/default.nix b/pkgs/development/python-modules/metakernel/default.nix
> @@ -0,0 +1,32 @@
> +{ lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  ipykernel,
> +  isPy27,
> +  mock,
> +  pytest
> +}:

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
, ipykernel
, isPy27
, mock
, pytest
}:
```
