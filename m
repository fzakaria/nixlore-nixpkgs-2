From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5+XMonad option missing in login manager
Date: Mon, 05 Sep 2022 06:34:14 +0000
Message-ID: <150741.c1236589612@nixpkgs.nixlore.dev>
In-Reply-To: <150741@nixpkgs.nixlore.dev>
References: <150741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150741#issuecomment-1236589612
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then you have 3 options:

1. recreate the functionality from the nixos module that creates the wrapper script
2. expose `xmonad` from the nixos module through a `finalPackage` (or whatever you call it) attribute and use that to build your path
3. patch the xmonad nixos module to write out the systemd unit
