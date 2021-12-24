From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunyan-rs: 0.1.6 -> 0.1.7
Date: Fri, 24 Dec 2021 03:13:38 +0000
Message-ID: <151949.r839713606@nixpkgs.nixlore.dev>
In-Reply-To: <151949@nixpkgs.nixlore.dev>
References: <151949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151949#pullrequestreview-839713606
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with:
```sh
nix-build -A bunyan-rs && \
curl https://raw.githubusercontent.com/LukeMathWalker/bunyan/main/tests/all/corpus/all.log | ./result/bin/bunyan
```
lgtm.

Reviewed-by: netcrns <netcrns@users.noreply.github.com>
