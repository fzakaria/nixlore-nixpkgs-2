From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-0_56-kernel: init at 0.56.0
Date: Fri, 26 May 2023 17:43:11 +0000
Message-ID: <233838.c1564718991@nixpkgs.nixlore.dev>
In-Reply-To: <233838@nixpkgs.nixlore.dev>
References: <233838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233838#issuecomment-1564718991
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah cool, yes, those look much nicer than having custom bindgen versions.

From my experience handling the patches is a pain, because we will also have to update them retroactively for old kernels when bindgen changes. But YMMV. I'm just happy, if we get Rust support in the NixOS kernel to fly. :)

> That sounds reasonable, although we'll still have to override bindgen to use a newer Clang. 

I don't think so. Back in https://github.com/NixOS/nixpkgs/pull/179581, we had to do it, because bindgen was built against some ancient clang. Now it's built against 11, which is sufficient for building the kernel.
