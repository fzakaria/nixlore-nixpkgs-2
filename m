From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Review package examples from manual
Date: Mon, 04 Sep 2023 16:53:05 +0000
Message-ID: <253291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253291
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We teach packaging using examples, but i think these examples don't follow latest best practices.

https://nixos.org/manual/nixpkgs/stable/#chap-quick-start

One thing is that in `src` it often uses `sha256 =` instead of `hash =` which is used in the Fetching Sources section. The manual should provide consistent information.

- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/he/hello/package.nix
- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/archivers/cpio/default.nix
- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gmp/5.1.x.nix
- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/newsreaders/pan/default.nix
- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/http/apache-httpd/2.4.nix
- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/common.nix
- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/jdiskreport/default.nix
- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix
- [ ] https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/adobe-reader/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253291
