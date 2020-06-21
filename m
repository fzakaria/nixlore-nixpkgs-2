From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: fix build and update from 1.0.5 -> 1.0.9
Date: Sun, 21 Jun 2020 15:11:10 +0000
Message-ID: <91222.rc443229020@nixpkgs.nixlore.dev>
In-Reply-To: <91222.patch.5bbb44f50c4c@nixpkgs.nixlore.dev>
References: <91222@nixpkgs.nixlore.dev> <91222.patch.5bbb44f50c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91222#discussion_r443229020
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crashtest/default.nix b/pkgs/development/python-modules/crashtest/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, pytest }:

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, isPy27, pytest }:
```
