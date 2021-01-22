From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Fri, 22 Jan 2021 16:39:05 +0000
Message-ID: <110270.c765537902@nixpkgs.nixlore.dev>
In-Reply-To: <110270@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#issuecomment-765537902
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse You have already had a look at #109915 which is superseded by this PR, so maybe you could guide us through the final steps to merge it?  The tests work on x86_64 but fail on aarch64 with
```
nix-instantiate: src/libexpr/attr-set.hh:55: void nix::Bindings::push_back(const nix::Attr&): Assertion `size_ < capacity_' failed.
```
Do you have any idea why or how to fix this?  If not, I guess we could just disable the test for aarch64.
