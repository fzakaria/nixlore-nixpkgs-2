From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfakewebcam: init at 0.1.0
Date: Tue, 27 Jul 2021 09:03:12 +0000
Message-ID: <131617.rc677260933@nixpkgs.nixlore.dev>
In-Reply-To: <131617.patch.656524c41608@nixpkgs.nixlore.dev>
References: <131617@nixpkgs.nixlore.dev> <131617.patch.656524c41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131617#discussion_r677260933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfakewebcam/default.nix b/pkgs/development/python-modules/pyfakewebcam/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchPypi, numpy, opencv4, ... }:

```suggestion
{ lib, buildPythonPackage, fetchPypi, numpy, opencv4 }:
```
