From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix build ignores allowUnsupportedSystem in config.nix because it's impure
Date: Mon, 14 Feb 2022 22:29:21 +0000
Message-ID: <158740.c1039637230@nixpkgs.nixlore.dev>
In-Reply-To: <158740@nixpkgs.nixlore.dev>
References: <158740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158740#issuecomment-1039637230
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solvable where nixpkgs is a flake input. Maybe it can be also be done with registry trickery?
See
- https://github.com/NixOS/nixpkgs/pull/160061
