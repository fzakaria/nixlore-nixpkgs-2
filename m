From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.croniter: 0.3.37 -> 1.0.1
Date: Mon, 18 Jan 2021 05:15:46 +0000
Message-ID: <109687.r570175744@nixpkgs.nixlore.dev>
In-Reply-To: <109687@nixpkgs.nixlore.dev>
References: <109687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109687#pullrequestreview-570175744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

some regressions
```
  Requirement already satisfied: colorlog in /nix/store/ql3f6gn3slhfrv882fbbnf18703zzv7n-python3.7-colorlog-4.7.2/lib/python3.7/site-packages (from apache-airflow==1.10.5) (4.7.2)
  ERROR: Could not find a version that satisfies the requirement croniter<0.4,>=0.3.17 (from apache-airflow)
  ERROR: No matching distribution found for croniter<0.4,>=0.3.17
cannot build derivation '/nix/store/wvh7xpwvl2b5nw1pvbzkfsingq1s8ksc-env.drv': 4 dependencies couldn't be built
error: --- Error ----------------------------------------- nix
build of '/nix/store/wvh7xpwvl2b5nw1pvbzkfsingq1s8ksc-env.drv' failed

```
