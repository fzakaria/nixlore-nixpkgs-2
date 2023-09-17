From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Sun, 17 Sep 2023 23:53:54 +0000
Message-ID: <255208.rc1328167726@nixpkgs.nixlore.dev>
In-Reply-To: <255208.rc1328030747@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev> <255208.rc1328030747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#discussion_r1328167726
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh

Looks like it's already being tested https://github.com/NixOS/nixpkgs/blob/d64d76d2f13e4ca04c5d50fc7eb6cc1a284d39c0/pkgs/test/make-wrapper/default.nix#L67


Let's do the same `reenableGlob` thing in here too

https://github.com/NixOS/nixpkgs/blob/d64d76d2f13e4ca04c5d50fc7eb6cc1a284d39c0/pkgs/build-support/setup-hooks/make-wrapper.sh#L66-L70



Do you think noglob is only necessary in `addFlags`?
