From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: don't enable LTO on darwin
Date: Fri, 07 May 2021 18:29:19 +0000
Message-ID: <122058.c834676543@nixpkgs.nixlore.dev>
In-Reply-To: <122058@nixpkgs.nixlore.dev>
References: <122058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122058#issuecomment-834676543
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same failures on 48c084a33ee925a3cfb08f51ed6b3bcdb6291c93. I think it might be an issue with my version of osx (which is 10.12.6). it looks like during configure, it's picking up blas from /nix/store/sjbaxyq59vish88xvy3yrki16ga0b33k-blas-3/lib/libblas.dylib, but at runtime it's pickup up blas from /usr/lib/libblas.dylib.
