From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: fix building on Apple Silicon
Date: Sun, 11 Apr 2021 13:17:27 +0000
Message-ID: <119133.c817306637@nixpkgs.nixlore.dev>
In-Reply-To: <119133@nixpkgs.nixlore.dev>
References: <119133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119133#issuecomment-817306637
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119133` at 024f87a4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- amarok (amarok-kf5)
- mysql-workbench

  3 packages built successfully:

- cqrlog
- mysql57
- powerdns

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/sql/mysql/5.7.x.nix:79:3:
```
   |
79 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/sql/mysql/5.7.x.nix:83:5:
```
   |
83 |     license = with licenses; [
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/sql/mysql/5.7.x.nix:83:5:
```
   |
83 |     license = with licenses; [
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/servers/sql/mysql/5.7.x.nix:83:5:
```
   |
83 |     license = with licenses; [
   |     ^
```
--------

Result of `nixpkgs-review pr 119133` at 024f87a4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mysql-workbench

  3 packages built successfully:

- cqrlog
- mysql57
- powerdns
