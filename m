From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] greetd: init at 0.7.0
Date: Wed, 10 Feb 2021 16:54:59 +0000
Message-ID: <102242.c776856925@nixpkgs.nixlore.dev>
In-Reply-To: <102242@nixpkgs.nixlore.dev>
References: <102242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102242#issuecomment-776856925
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be ok for you if I create a PR for that?

@qzle Sure!
[I wrote something](https://github.com/luc65r/nixpkgs/blob/nixos/greetd/nixos/modules/services/wayland/greetd.nix), but I've been too lazy to test it.

> That doesn't really make classification easier though. I guess `display-managers` is fine? There is a hard dependency on PAM, so `os-specific/linux` would also be correct.

That was my reasoning, I guess it doesn't really matter where it is.
