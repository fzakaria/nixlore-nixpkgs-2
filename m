From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Sun, 02 Apr 2023 05:57:09 +0000
Message-ID: <223861.c1493232073@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1493232073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm generally in favor of the goal here.  I need a bit more time to review this; I recall from [the last time I dealt with this stuff](https://github.com/NixOS/nixpkgs/pull/185284/files#diff-10c17eab0cbd57b3aa706dfd0f6a69d5fe853eae98e428a28a642eb80242567e) that it was hairy.

> Let's try your change as is and see if it works on multilib.

To test the effect of this deletion requires MIPS hardware (i.e. a native build) which Hydra doesn't have:

https://github.com/NixOS/nixpkgs/blob/77c642acb22ed80c0880b68caa0837d38dbee171/pkgs/stdenv/linux/default.nix#L119

I'm working on starting a build on one of my mips machines to confirm this.
