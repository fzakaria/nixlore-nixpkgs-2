From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plover.dev and plover.stable will not start. Error is: Xlib.error.DisplayConnectionError: Can't connect to display ":0": b'No protocol specified\n'
Date: Mon, 18 Oct 2021 17:22:56 +0000
Message-ID: <141797.c945995194@nixpkgs.nixlore.dev>
In-Reply-To: <141797@nixpkgs.nixlore.dev>
References: <141797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141797#issuecomment-945995194
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin , I'm using flakes, rather than channels, so [I'm on unstable](https://github.com/JonathanReeve/dotfiles/blob/master/dotfiles/flake.nix#L9). Even with today's updates, the error persists. Maybe it works for you or for others if you have QT plugins or libraries installed independently? Try opening plover in a pure shell and running it.
