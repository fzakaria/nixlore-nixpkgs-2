From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 91: busybox-1.31.1: 1 advisory [8.1]
Date: Fri, 07 Aug 2020 14:07:44 +0000
Message-ID: <94722.c670535341@nixpkgs.nixlore.dev>
In-Reply-To: <94722@nixpkgs.nixlore.dev>
References: <94722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94722#issuecomment-670535341
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92

The nixpkgs in both 20.03 and current master is 1.31.1. The [patch](https://git.busybox.net/busybox/commit/?id=45fa3f18adf57ef9d743038743d9c90573aeeb91) is not included until busybox 1.32.0, which is marked as an unstable release.

As far as I can tell, we do not by default use busybox in a vulnerable configuration, however somebody could easily compile a vulnerable version by mistake by modifying `extraConfig`.

What do you think? Should we backport the patch to 1.31.1?
