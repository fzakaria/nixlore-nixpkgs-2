From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.23 -> 1.24
Date: Thu, 27 Oct 2022 07:47:40 +0000
Message-ID: <194551.c1293127177@nixpkgs.nixlore.dev>
In-Reply-To: <194551@nixpkgs.nixlore.dev>
References: <194551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194551#issuecomment-1293127177
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build of some kernels: https://hydra.nixos.org/eval/1784097#tabs-now-fail
```
FAILED: load BTF from vmlinux: Unknown error -22
```
