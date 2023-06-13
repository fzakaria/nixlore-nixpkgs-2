From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xdg-open does not work in steam-run
Date: Tue, 13 Jun 2023 17:49:16 +0000
Message-ID: <237581.c1589770515@nixpkgs.nixlore.dev>
In-Reply-To: <237581@nixpkgs.nixlore.dev>
References: <237581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237581#issuecomment-1589770515
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `xdg-open https://nixos.org/` work from a terminal or no?

Also if you run `dbus-update-activation-environment --systemd --all` from a terminal and try again does it work?

It's possibly an issue with the graphical session's environment variables not getting importing into the systemd user scope
