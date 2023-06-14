From: "otargowski" <otargowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apipkg` build failure on x86_64-linux as of `e3f7ddd4`
Date: Wed, 14 Jun 2023 20:32:57 +0000
Message-ID: <236949.c1591940101@nixpkgs.nixlore.dev>
In-Reply-To: <236949@nixpkgs.nixlore.dev>
References: <236949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236949#issuecomment-1591940101
X-GitHub-Login: otargowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this may have something to do with non-nixos setups, as it does work for me on a nixos machine when I turn off the non-nixos builder.
Alternatively, I may have something messed up in the system, as I run nix-daemon with just ``doas nix-daemon``.
As for my nix.conf, the build still fails even with just these 2 lines:
```
build-users-group = nixbld
experimental-features = nix-command flakes
```
