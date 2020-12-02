From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.11.1 -> 1.12.0
Date: Wed, 02 Dec 2020 15:34:28 +0000
Message-ID: <105679.r542959494@nixpkgs.nixlore.dev>
In-Reply-To: <105679@nixpkgs.nixlore.dev>
References: <105679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105679#pullrequestreview-542959494
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

tests pass
```
https://github.com/NixOS/nixpkgs/pull/105679
5 packages built:
qsyncthingtray syncthing syncthing-cli syncthing-discovery syncthing-relay

$ nix-shell /home/jon/.cache/nixpkgs-review/pr-105679-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-105679-1]$ nix build -f ./nixpkgs/ nixosTests.syncthing
[47 built, 9 copied (265.9 MiB), 21.2 MiB DL]
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
