From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.9.36 -> 0.9.37
Date: Tue, 24 Jan 2023 07:43:28 +0000
Message-ID: <212257.c1401503692@nixpkgs.nixlore.dev>
In-Reply-To: <212257@nixpkgs.nixlore.dev>
References: <212257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212257#issuecomment-1401503692
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine now on aarch64-darwin, but still fails on x86_64-darwin
```
error: failed to run custom build command for `librocksdb-sys v0.8.0+7.4.4`
```
Can we make it use system rocksdb?
