From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage.nix: revert deletion of gcc.abi="elfv2" from 82ff1f5
Date: Fri, 16 Sep 2022 07:07:07 +0000
Message-ID: <191436.r1110195687@nixpkgs.nixlore.dev>
In-Reply-To: <191436@nixpkgs.nixlore.dev>
References: <191436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191436#pullrequestreview-1110195687
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested it with `nix build 'github:NixOS/nixpkgs/pull/191436/head#pkgsCross.ppc64.pkgsStatic.busybox'` at it works great again. Sorry about the flop, I somehow thought that musl would auto-select the ELFv2 ABI, but forgot to test it...

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
