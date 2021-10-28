From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: include zstd in module dependencies
Date: Thu, 28 Oct 2021 13:39:46 +0000
Message-ID: <143238.c953855398@nixpkgs.nixlore.dev>
In-Reply-To: <143238@nixpkgs.nixlore.dev>
References: <143238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143238#issuecomment-953855398
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not needed unless the kernel option is enabled, which isn't by default here.

`zstd` added to kernel.
https://github.com/NixOS/nixpkgs/commit/44864fd0f4d3bbdcb190dd3b75d1d6ee5e422898#diff-fe8b36198699f918279e8aa4f40db39a65f6bfe2cecbd7947caab288d0451f52R309
