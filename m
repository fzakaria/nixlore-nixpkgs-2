From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2022.3.2 -> 2022.3.3
Date: Sat, 11 Mar 2023 15:00:04 +0000
Message-ID: <220285.c1464929457@nixpkgs.nixlore.dev>
In-Reply-To: <220285@nixpkgs.nixlore.dev>
References: <220285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220285#issuecomment-1464929457
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting different hashes now:

```
error: hash mismatch in fixed-output derivation '/nix/store/aj0aqc0sf9cbs9x70057hv142j872g40-ideaIC-2022.3.3.tar.gz.drv':
         specified: sha256-5agl0Miwmij9zkW0PC0smb8CJF8oyYxN8fxanZJGO9k=
            got:    sha256-aZSS+1qd51AlD9qtyl/JISEU7kRaUIdbWbvJnwGHwuQ=
error: 1 dependencies of derivation '/nix/store/50zv4z56gs0gww9skpl32b9qzwa8v6fb-idea-community-2022.3.3.drv' failed to build
error: hash mismatch in fixed-output derivation '/nix/store/5w62q1fzhrryri0ja52jb0aah28hins4-ideaIU-2022.3.3.tar.gz.drv':
         specified: sha256-ARAmJ6SsF2ScyDrIMDZvhP4xR831bz3gSiK0m/rc/z8=
            got:    sha256-wwK9hLSKVu8bDwM+jpOg2lWQ+ASC6uFy22Ew2gNTFKY=
error: 1 dependencies of derivation '/nix/store/ay5ry54373nlhhb205n8sv6s1872b6jy-idea-ultimate-2022.3.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/7q1h3lc3hs5qsz68a6kj3cdh4wxjz9wp-review-shell.drv' failed to build
```
