From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.0.0 -> 5.1.1
Date: Fri, 15 Apr 2022 08:08:41 +0000
Message-ID: <168476.c1099948566@nixpkgs.nixlore.dev>
In-Reply-To: <168476@nixpkgs.nixlore.dev>
References: <168476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168476#issuecomment-1099948566
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela i went through all the build-logs of nixpkgs-upkeep liked to #168568
```
augmax -> jaxlib
flax -> jaxlib
jax -> jaxlib
jaxlib
jaxlibWithCude -> jaxlib
optax -> jaxlib
tensorflow-bin ->  ERROR: No matching distribution found for tensorflow-estimator<2.8,~=2.7.0rc0
tensorflow-bin-cuda -> ERROR: No matching distribution found for tensorflow-estimator<2.8,~=2.7.0rc0
tensorflow-datasets -> jaxlib
wandb -> tests failing
```
the failures due to jaxlib might be resolved by #168716

so I'm unclear if there is anything left to do for me here. please advice ;)

P.S.: jax just released v0.3.6 two days ago which included the bump to bazel 5.1.1
