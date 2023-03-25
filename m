From: "jgarte" <jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: Add runtime dependencies
Date: Sat, 25 Mar 2023 00:02:26 +0000
Message-ID: <163404.c1483610562@nixpkgs.nixlore.dev>
In-Reply-To: <163404@nixpkgs.nixlore.dev>
References: <163404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163404#issuecomment-1483610562
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jasom I don't have access to merge it but LGTM.

Although, you can do more [patching](https://github.com/NixOS/nixpkgs/pull/163404/files#diff-56b9625af2b5c85ae2894c40db43fb2045e4b900cd5d20f9ce0f31bac17349feR16). 

See the [guix package](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/mail.scm?id=48b87dfd4891a8f4dad82a0377a9792747115fb5#n1542) for `bower` for a list of other things to patch in [prog_config.m](https://github.com/wangp/bower/blob/60f5e0bd97a47960c69fdefc010fcf5a4141ec85/src/prog_config.m#L525).

I added source links below for those three:

- [false](https://github.com/wangp/bower/blob/60f5e0bd97a47960c69fdefc010fcf5a4141ec85/src/prog_config.m#L525)

- [notmuch](https://github.com/wangp/bower/blob/60f5e0bd97a47960c69fdefc010fcf5a4141ec85/src/prog_config.m#L1016)

-  [sendmail](https://github.com/wangp/bower/blob/60f5e0bd97a47960c69fdefc010fcf5a4141ec85/src/prog_config.m#L1051)

Thanks for your contribution!
