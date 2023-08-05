From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish shell installed with nix error at startup: "Runtime path not available."
Date: Sat, 05 Aug 2023 17:47:40 +0000
Message-ID: <247228.c1666563726@nixpkgs.nixlore.dev>
In-Reply-To: <247228@nixpkgs.nixlore.dev>
References: <247228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247228#issuecomment-1666563726
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I was asking about `/tmp/fish.`, including the period, not `/tmp/fish`, excluding the period.

I don't know why it fixes it, but if you grep their codebase for one of those error messages, you'll find the function in question. Maybe Ubuntu doesn't enable XDG base dir stuff by default? I dunno, I don't use it.
