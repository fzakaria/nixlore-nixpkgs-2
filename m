From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: include config in package
Date: Tue, 03 May 2022 18:22:02 +0000
Message-ID: <171422.c1116416861@nixpkgs.nixlore.dev>
In-Reply-To: <171422@nixpkgs.nixlore.dev>
References: <171422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171422#issuecomment-1116416861
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be a better idea to include extensions as an extra source for the calamares package rather than a separate package? But for testing purposes, you can always run `results/calamares/bin/calamares -d` with an appropriate `settings.conf` in the current directory. Definitely not ideal right now

Edit: If I do make a change to that though, it would only be to the `calamares-nixos` package. The regular `calamares` package won't see any of the changes, the behavior will be the same as before
