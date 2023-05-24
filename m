From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/legit: init
Date: Wed, 24 May 2023 17:33:28 +0000
Message-ID: <233619.rc1204551571@nixpkgs.nixlore.dev>
In-Reply-To: <233619.patch.8d3370e6cee9@nixpkgs.nixlore.dev>
References: <233619@nixpkgs.nixlore.dev> <233619.patch.8d3370e6cee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233619#discussion_r1204551571
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/legit.nix b/nixos/tests/legit.nix
> @@ -0,0 +1,54 @@
> +import ./make-test-python.nix ({ lib, pkgs }:

```suggestion
import ./make-test-python.nix ({ lib, pkgs, ... }:
```
