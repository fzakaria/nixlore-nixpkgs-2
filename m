From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Thu, 18 Feb 2021 17:14:52 +0000
Message-ID: <113230.c781500165@nixpkgs.nixlore.dev>
In-Reply-To: <113230@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#issuecomment-781500165
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm is that from `x86-64_linux`?

* `galene` should've been fixed in https://github.com/NixOS/nixpkgs/pull/113230/commits/67643e9fc5a5b701a1477457c03981b400123cac
* `ipfs-cluster` may need another try, since it worked for me on both `aarch64-linux` and `x86_64-darwin`
* `dask-gateway-server` is should've been fixed by https://github.com/NixOS/nixpkgs/pull/113230/commits/df7e2c46da6a717476c97d33e13826d351bc9c24 (just pushed)
* `prometheus` should've been fixed in https://github.com/NixOS/nixpkgs/pull/113230/commits/6ea9ec2672075d8b8eccd18b541f8024421d450e

I haven't seen any new failures on `x86_64-darwin` other than `dask-gateway-server` which is fixed now.

As soon as @zimbatm can confirm that the issues are fixed for them on the up-to-date branch, I think it's ready to go.

Staging has been merged into master as well: #112095.
