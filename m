From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 17 Sep 2023 20:12:40 +0000
Message-ID: <216245.c1722558178@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1722558178
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've updated Howdy as well. `howdy-gtk` now comes along with it, and it works quite well.

I've set `linux-enable-ir-emitter` to only work in `/var/lib/linux-enable-ir-emitter`, so no more writing to `/etc`.
Note that, with 5.0.2, I've had to run `configure -m` to get it to actually generate a driver for my laptop. Took like 50 `n` presses to get it right. Letting it auto-configure resulted might've worked if I let it run long enough, but it looked broken.
