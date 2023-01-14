From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.9.1 -> 0.10.1
Date: Sat, 14 Jan 2023 02:53:25 +0000
Message-ID: <210324.rc1070202035@nixpkgs.nixlore.dev>
In-Reply-To: <210324.r1248709159@nixpkgs.nixlore.dev>
References: <210324@nixpkgs.nixlore.dev> <210324.r1248709159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210324#discussion_r1070202035
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.0.nix b/pkgs/development/compilers/zig/0.10.0.nix
> @@ -0,0 +1,69 @@
> +{ lib

If we are keeping the old release, then it is not an upgrade, but an addition.

So, split this commit into two:

1. the first one will rename the old `default.nix` file to a new `0.9.1.nix` (and updating `all-packages.nix` accordingly, to keep the "buildability");
2. the second one adding Zig 0.10, with a title:

```
zig_0_10: init at 0.10.0
```
