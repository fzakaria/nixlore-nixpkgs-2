From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.9.36 -> 0.9.37
Date: Tue, 24 Jan 2023 11:37:50 +0000
Message-ID: <212257.r1267336384@nixpkgs.nixlore.dev>
In-Reply-To: <212257@nixpkgs.nixlore.dev>
References: <212257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212257#pullrequestreview-1267336384
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sadly the build timed out on x86_64-darwin:
```
error: building of '/nix/store/4nv58bsn4djlcj10xi7fv3c3gl04xwpi-polkadot-0.9.37.drv!out' from .drv file timed out after 3600 seconds
```
But it did build past librocksdb-sys, hope it works on hydra.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
