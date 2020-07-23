From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhdhomerun: git -> 20200521
Date: Thu, 23 Jul 2020 14:48:24 +0000
Message-ID: <93671.c663050624@nixpkgs.nixlore.dev>
In-Reply-To: <93671@nixpkgs.nixlore.dev>
References: <93671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93671#issuecomment-663050624
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit unsure why this fails.

When I run `nix-shell -p nixpkgs-review --run "nixpkgs-review wip` I get this error:

`error: patch failed: pkgs/development/libraries/libhdhomerun/default.nix:1
error: pkgs/development/libraries/libhdhomerun/default.nix: patch does not apply
Failed to apply diff in /home/louis/.cache/nixpkgs-review/rev-c2e6ac97a41835d77084b7623b49ec181884c26b-dirty-10/nixpkgs`

Commenting the patchPhase and 3 preceding lines does not help.
