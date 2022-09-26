From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent eval breakage in CUDA extensions
Date: Mon, 26 Sep 2022 01:51:19 +0000
Message-ID: <192958.c1257370615@nixpkgs.nixlore.dev>
In-Reply-To: <192958@nixpkgs.nixlore.dev>
References: <192958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192958#issuecomment-1257370615
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got that error from `nixpkgs-review`, and it looks like ofborg has thrown up the same error.  It looks like it's happening when building the package `caffe`, but when I run,
```sh
NIXPKGS_ALLOW_UNFREE=1 nix-build -A caffe
```
From my `nixpkgs` checkout, it builds just fine.  How do we find out what nix expression is being evaluated that hits this error?
