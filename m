From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Sat, 19 Feb 2022 23:37:45 +0000
Message-ID: <154764.rc810549238@nixpkgs.nixlore.dev>
In-Reply-To: <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r810549238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
> @@ -0,0 +1,29 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }:

```suggestion
import ./make-test-python.nix ({ pkgs, lib, ... }:
```
