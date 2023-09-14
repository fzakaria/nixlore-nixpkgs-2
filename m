From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 14 Sep 2023 08:19:54 +0000
Message-ID: <216245.c1718983442@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1718983442
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which also breaks the `nixos-build switch` process

While it does fail, the system has already switched to the new generation before that service failed. 

> it just says the "/usr/libexec/linux-enable-ir-emitter/driver-generator" doesn't exist when I go to run it.

Does not happen to me, but I also don't use the method I've described in that comment. I might've modified the modules/packages just a bit so it doesn't happen to me. Feel free to check out [my dots](https://github.com/fufexan/dotfiles).
