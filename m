From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchMaven: `m2install.nix` and `fetchmavenartifact/default.nix` seems duplicated
Date: Fri, 22 Oct 2021 23:57:48 +0000
Message-ID: <142618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142618
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The two files [`pkgs/development/java-modules/m2install.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/java-modules/m2install.nix) and [`pkgs/build-support/fetchmavenartifact/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchmavenartifact/default.nix) seems to do almost the same thing.

I'm not sure if the duplication is meant to minimize the dependency of the `java-modules` expressions. Even so, the web address list in the `fetchmavenartifact/default.nix` can be moved to `mirror.nix` to make it available for both expressions.

If there are just happen to be there, they can be merged IMHO.

CC: @k0001 @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142618
