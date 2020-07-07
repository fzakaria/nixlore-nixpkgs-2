From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypubsub: init at 4.0.3
Date: Tue, 07 Jul 2020 18:26:26 +0000
Message-ID: <92385.rc451060892@nixpkgs.nixlore.dev>
In-Reply-To: <92385.patch.37a5f2452b62@nixpkgs.nixlore.dev>
References: <92385@nixpkgs.nixlore.dev> <92385.patch.37a5f2452b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92385#discussion_r451060892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pytest }:

```suggestion
{ lib, buildPythonPackage, fetchFromGitHub, isPy27, pytest }:
```
