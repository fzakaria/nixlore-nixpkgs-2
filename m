From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clifford: fix tests
Date: Sun, 27 Sep 2020 18:47:32 +0000
Message-ID: <98404.c699672699@nixpkgs.nixlore.dev>
In-Reply-To: <98404@nixpkgs.nixlore.dev>
References: <98404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98404#issuecomment-699672699
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[1 built (1 failed), 2 copied (0.9 MiB), 0.2 MiB DL]
error: build of '/nix/store/71hk7918w2pmmv4p92ri4x4fvlbdk8d2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/98404
1 package failed to build:
python38Packages.clifford

1 package built:
python37Packages.clifford
```
unfortunately, the python38 failure isn't very useful:
```
/nix/store/gnylh7dnvw9rcaz4y64f89z6x69rkcz2-pytest-check-hook/nix-support/setup-hook: line 40:    62 Aborted                 (core dumped) /nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5/bin/python...
```
