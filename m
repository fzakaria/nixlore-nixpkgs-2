From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.roombapy: init at 1.6.2-1
Date: Sun, 17 Jan 2021 15:54:10 +0000
Message-ID: <109642.rc559200194@nixpkgs.nixlore.dev>
In-Reply-To: <109642.patch.607505005e6d@nixpkgs.nixlore.dev>
References: <109642@nixpkgs.nixlore.dev> <109642.patch.607505005e6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109642#discussion_r559200194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPythonPackage, fetchPypi, lib, pythonPackages }:
> +buildPythonPackage rec {

```suggestion
{ buildPythonPackage, fetchPypi, lib, paho-mqt }:

buildPythonPackage rec {
```
