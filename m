From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brother: init at 0.1.14
Date: Mon, 03 Aug 2020 12:33:37 +0000
Message-ID: <94568.r459987736@nixpkgs.nixlore.dev>
In-Reply-To: <94568@nixpkgs.nixlore.dev>
References: <94568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94568#pullrequestreview-459987736
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review gives me that:

```bash
[8 built (2 failed), 105 copied (197.3 MiB), 43.9 MiB DL]
error: build of '/nix/store/wark1gyjszmbycf8xw9k1sn9cm5s2cbz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/94568
2 packages failed to build:
python27Packages.pytest-tornasync python37Packages.brother

5 packages built:
python37Packages.pytest-tornasync python37Packages.pytest-trio python38Packages.brother python38Packages.pytest-tornasync python38Packages.pytest-trio
```

I did not look into it, but it should be looked into or some packages should probably be disabled for some python versions (if this is the problem).
