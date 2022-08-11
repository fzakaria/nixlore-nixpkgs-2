From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.c-ares: fix CMake shim
Date: Thu, 11 Aug 2022 00:02:50 +0000
Message-ID: <185777.r1069065549@nixpkgs.nixlore.dev>
In-Reply-To: <185777@nixpkgs.nixlore.dev>
References: <185777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185777#pullrequestreview-1069065549
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, passes a sanity check:
```
[nix-shell:~/.cache/nixpkgs-review/pr-185777/nixpkgs]$ nix-instantiate . -A c-ares.cmake-config
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/18k620zrvswllf4glg7b19iik5layzna-c-ares-config.cmake.drv

[nix-shell:~/.cache/nixpkgs-review/pr-185777/nixpkgs]$ git stash
Saved working directory and index state WIP on (no branch): 89e89c8f6a1 Merge pull request #186009 from r-ryantm/auto-update/python3.10-mariadb

[nix-shell:~/.cache/nixpkgs-review/pr-185777/nixpkgs]$ nix-instantiate . -A c-ares.cmake-config
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/18k620zrvswllf4glg7b19iik5layzna-c-ares-config.cmake.drv
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
