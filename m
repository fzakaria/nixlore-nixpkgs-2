From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Call for help: build failure: tensorflow
Date: Wed, 27 Sep 2023 10:21:36 +0000
Message-ID: <250245.c1737121118@nixpkgs.nixlore.dev>
In-Reply-To: <250245@nixpkgs.nixlore.dev>
References: <250245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250245#issuecomment-1737121118
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Help from someone experienced with x86_64-darwin would also be great. There was quite some progress here (https://github.com/NixOS/nixpkgs/pull/255998) on Linux platforms, but a Darwin developer might know something about undeclared `DISPATCH_APPLY_AUTO` identifiers (see https://logs.ofborg.org/?key=nixos/nixpkgs.255998&attempt_id=1b644ce1-ba04-4473-9e1a-94937ca086fd), which, telling from the manpage (https://www.mankier.com/3/dispatch_apply), would be expected to be there when including `dispatch/dispatch.h`, but is not anyway.
