From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 21 Sep 2020 19:18:10 +0000
Message-ID: <89793.c696318038@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-696318038
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a lot of these seem to be due to `fn-common` being default now: https://wiki.gentoo.org/wiki/Gcc_10_porting_notes/fno_common

LFS has fixes for many of those: [cpio](http://www.linuxfromscratch.org/blfs/view/svn/general/cpio.html), [sharutils](http://www.linuxfromscratch.org/blfs/view/svn/general/sharutils.html).
