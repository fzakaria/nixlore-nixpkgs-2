From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caldavclientlibrary-asynk: remove due to prolonged breakage
Date: Thu, 13 Aug 2020 18:51:21 +0000
Message-ID: <95356.c673650210@nixpkgs.nixlore.dev>
In-Reply-To: <95356@nixpkgs.nixlore.dev>
References: <95356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95356#issuecomment-673650210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asynk hasn't been touched (besides treewide PRs) since 2017. I think it's safe to assume that it's likely to remain broken.

```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-95356/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages removed:
ASynK (†2.0.0) python2.7-caldavclientlibrary-asynk-asynkdev (†)

Nothing changed
https://github.com/NixOS/nixpkgs/pull/95356
$ nix-shell /home/jon/.cache/nixpkgs-review/pr-95356/shell.nix
```
