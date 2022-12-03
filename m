From: "ISSOtm" <ISSOtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rgbds: 0.6.0 -> 0.6.1
Date: Sat, 03 Dec 2022 13:51:47 +0000
Message-ID: <204289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204289
X-GitHub-Login: ISSOtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: rgbds
current version: 0.6.0
desired version: 0.6.1

###### Notify maintainers

maintainers: @matthewbauer @meithecatte 

###### Note for maintainers

This bugfix releases fixes a few issues and crashes introduced by v0.6.0; please refer to [the release notes](https://github.com/gbdev/rgbds/releases/v0.6.1) for more info.

As for the build failure on macOS, this was due to a premature addition of `-flto=auto` to the default build flags, which [was not supported by macOS pre-12](https://github.com/Homebrew/homebrew-core/pull/112184#issuecomment-1265563702). This has been reverted in gbdev/rgbds@ec2d1312ef39a18e9e8fe155bf91d58c79b5878b, so this should be able to be removed now:

https://github.com/NixOS/nixpkgs/blob/e76c78d20685a043d23f5f9e0ccd2203997f1fb1/pkgs/development/compilers/rgbds/default.nix#L14

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204289
