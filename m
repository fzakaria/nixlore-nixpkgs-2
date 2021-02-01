From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cachetools: 4.1.1 -> 4.2.1
Date: Mon, 01 Feb 2021 10:14:30 +0000
Message-ID: <111483.c770741920@nixpkgs.nixlore.dev>
In-Reply-To: <111483@nixpkgs.nixlore.dev>
References: <111483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111483#issuecomment-770741920
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The override in python-packages.nix for cachetools_2 got broken.

I removed `cachetools_2`. It doesn't seems to used anywhere here.

```bash
~/nixpkgs]$ git grep "cachetools_2"
pkgs/top-level/python-packages.nix:    cachetools_2 = cachetools'.overridePythonAttrs (oldAttrs: rec {
pkgs/top-level/python-packages.nix:  in if isPy3k then cachetools' else cachetools_2;
```
