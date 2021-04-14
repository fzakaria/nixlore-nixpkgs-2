From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.woob: fix eval
Date: Wed, 14 Apr 2021 13:14:11 +0000
Message-ID: <119421.r635602772@nixpkgs.nixlore.dev>
In-Reply-To: <119421@nixpkgs.nixlore.dev>
References: <119421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119421#pullrequestreview-635602772
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, but I'd perhaps wait a while if authors/maintainers have a comment.

It wouldn't eval with python2 before this change anyway:
```
nix-repl> python2Packages.woob
error: cachetools-4.2.1 not supported for interpreter python2.7
```

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
