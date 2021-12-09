From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.freezegun: fix build
Date: Thu, 09 Dec 2021 23:05:35 +0000
Message-ID: <149920.c990383683@nixpkgs.nixlore.dev>
In-Reply-To: <149920@nixpkgs.nixlore.dev>
References: <149920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149920#issuecomment-990383683
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should only be the case if they are using the python310 set...
```
$ nix-env --option system x86_64-linux -f /home/jon/.cache/nixpkgs-review/pr-149920/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/149920
```
