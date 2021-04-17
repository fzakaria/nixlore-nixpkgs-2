From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] re2: 20201001 -> 20210401
Date: Sat, 17 Apr 2021 21:09:25 +0000
Message-ID: <119742.c821888036@nixpkgs.nixlore.dev>
In-Reply-To: <119742@nixpkgs.nixlore.dev>
References: <119742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119742#issuecomment-821888036
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119742` at 487a99b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  45 packages marked as broken and skipped:

- linuxPackages-libre.sysdig
- linuxPackages_4_4.sysdig
- linuxPackages_4_9.sysdig
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig
- linuxPackages_latest-libre.sysdig
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- ...

  150 packages skipped due to time constraints:

- arrow-cpp
- beancount (python38Packages.beancount)
- bear
- chromium
- clickhouse
- deja-dup
- dnsdist
- duplicity
- duply
- dvc-with-remotes
- ...

  8 packages built successfully:

- cre2
- grpc
- python38Packages.fb-re2
- python38Packages.googleapis-common-protos
- python39Packages.fb-re2
- python39Packages.googleapis-common-protos
- re2
- rubyPackages.re2 (rubyPackages_2_6.re2)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/re2/default.nix:35:3:
```
   |
35 |   meta = {
   |   ^
```
