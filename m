From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-fallback-paths seems out of date
Date: Fri, 18 Jun 2021 14:05:55 +0000
Message-ID: <127357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127357
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: (well, not really a package)

current version: 2.3.11
desired version: 2.3.12

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nix-fallback-paths.nix currently uses 2.3.11 while the latest version of nix is 2.3.12. This leads to some slightly confusing result:
```
$ nix upgrade-nix
[1 copied (7.3 MiB), 1.6 MiB DL]
replacing old 'nix-2.3.12'
installing 'nix-2.3.11'
building '/nix/store/ji6k18ilp2w5ai2jyc23mhzk4x82hw8w-user-environment.drv'...
created 592 symlinks in user environment
upgrade to version 2.3.11 done
```
Is this intended? If not, it probably should be updated.

###### Notify maintainers

maintainers:

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127357
