From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwifi error causing `systemd-journald` to log heavily on NixOS
Date: Wed, 08 Jul 2020 18:08:12 +0000
Message-ID: <92737.c655673909@nixpkgs.nixlore.dev>
In-Reply-To: <92737@nixpkgs.nixlore.dev>
References: <92737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92737#issuecomment-655673909
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is a nixos-specific issue, but more a kernel bug/driver problem causing log flood, combinded with your journal being on a slow medium. Also, this is missing information about what card and firmware is being used.

Especially as you were able to reproduce similar issues on Debian Testing, I'd propose trying with an even more recent kernel, and in case you can still reproduce, file a bug at your driver.
