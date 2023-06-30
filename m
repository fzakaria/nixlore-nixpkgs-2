From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnupg: fix gpg-agent when pinentryFlavor is null
Date: Fri, 30 Jun 2023 12:31:20 +0000
Message-ID: <240708.c1614586185@nixpkgs.nixlore.dev>
In-Reply-To: <240708@nixpkgs.nixlore.dev>
References: <240708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240708#issuecomment-1614586185
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what is the point of `pinentryFlavor = null`. The option default is already picking an appropriate package depending on the DE. Can't we just make the option non-nullable?

I set `pinentry-program` in my user's `gnupg.conf` to a script in my `~/.bin/` that I manage non decoratively. Hence I don't want `/etc/gnupg/gnupg.conf` to set it to anything, though I still want to use the systemd services NixOS provides.
