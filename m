From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.tensorflow: 1.15.2 -> 1.15.4
Date: Sun, 27 Sep 2020 18:22:15 +0000
Message-ID: <98921.r497100277@nixpkgs.nixlore.dev>
In-Reply-To: <98921@nixpkgs.nixlore.dev>
References: <98921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98921#pullrequestreview-497100277
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/98921
7 packages failed to build:
python37Packages.arviz python37Packages.baselines python37Packages.graph_nets python37Packages.mask-rcnn python37Packages.optuna python37Packages.pymc3 python37Packages.rl-coach

6 packages built:
python37Packages.dm-sonnet python37Packages.edward python37Packages.tensorflow python37Packages.tensorflow-probability python37Packages.tensorflowWithCuda python37Packages.tflearn
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
