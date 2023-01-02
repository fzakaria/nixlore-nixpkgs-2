From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Mon, 02 Jan 2023 08:24:35 +0000
Message-ID: <208478.r1233547686@nixpkgs.nixlore.dev>
In-Reply-To: <208478@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#pullrequestreview-1233547686
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hey, thanks for documenting all of this!

Except for `lib{mpfr,mpc,isl,gmp}.a` all of my review comments are just typos and minor stuff.  But please do take a look at the comments about how those are handled so we don't mislead people into thinking they are built by the final gcc['s stage1 bootstrap compiler] -- they aren't!

Reviewed-by: ghost <ghost@users.noreply.github.com>
