From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.5.1 -> 1.6.0
Date: Fri, 31 Jul 2020 08:15:25 +0000
Message-ID: <94156.r458995032@nixpkgs.nixlore.dev>
In-Reply-To: <94156@nixpkgs.nixlore.dev>
References: <94156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94156#pullrequestreview-458995032
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

having some issues with the cuda versions, but the default CPU versions seem fine:

```
https://github.com/NixOS/nixpkgs/pull/94156
5 packages failed to build:
python37Packages.pyro-ppl python37Packages.pytorchWithCuda python37Packages.tensorboardx python38Packages.pyro-ppl python38Packages.tensorboardx

17 packages built:
python37Packages.ignite python37Packages.pytorch python37Packages.pytorch-metric-learning python37Packages.pywick python37Packages.skorch python37Packages.tensorly python37Packages.torchgpipe python37Packages.torchvision python38Packages.ignite python38Packages.pytorch python38Packages.pytorch-metric-learning python38Packages.pytorchWithCuda python38Packages.pywick python38Packages.skorch python38Packages.tensorly python38Packages.torchgpipe python38Packages.torchvision
```
gits to cuda failure: https://gist.github.com/jonringer/5bffe6be2bdbaa8d2b92688c1a3b528f

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
