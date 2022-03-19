From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: fix build on machines where glibc does not provide L1 cache size
Date: Sat, 19 Mar 2022 15:08:53 +0000
Message-ID: <163854.c1073026696@nixpkgs.nixlore.dev>
In-Reply-To: <163854@nixpkgs.nixlore.dev>
References: <163854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163854#issuecomment-1073026696
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 163854` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 26 packages failed to build:

Are you building via qemu-user or real harware?
