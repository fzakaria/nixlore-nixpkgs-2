From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypubsub: init at 4.0.3
Date: Sun, 05 Jul 2020 23:26:18 +0000
Message-ID: <92385.rc449930297@nixpkgs.nixlore.dev>
In-Reply-To: <92385.patch.37a5f2452b62@nixpkgs.nixlore.dev>
References: <92385@nixpkgs.nixlore.dev> <92385.patch.37a5f2452b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92385#discussion_r449930297
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname ="PyPubSub";
> +  version = "4.0.3";

```suggestion
  version = "4.0.3";

```
