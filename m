From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 21 Oct 2020 06:02:30 +0000
Message-ID: <101214.c713325520@nixpkgs.nixlore.dev>
In-Reply-To: <101214@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#issuecomment-713325520
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For instance, without this PR, is it not possible to build ghc8.8.4 and ghc8.10.2 on aarch64? (If so, then we should probably prioritize getting this PR in.)

@cdepillabout: yes, ghc on aarch64 is completely broken now, at least on Hydra.nixos.org (and thus no binaries from cache.nixos.org).  That holds for 20.09 and master (20.03 seems OK).  Example: https://hydra.nixos.org/eval/1620539?filter=ghc
