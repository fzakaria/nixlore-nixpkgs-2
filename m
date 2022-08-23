From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg libinput configuration is ignored
Date: Tue, 23 Aug 2022 16:29:04 +0000
Message-ID: <188046.c1224311928@nixpkgs.nixlore.dev>
In-Reply-To: <188046@nixpkgs.nixlore.dev>
References: <188046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188046#issuecomment-1224311928
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It definitively works for me. And we also have tests that should prove it (assuming the tests for NixOS are being run): https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/libinput.nix

As can be seen in the tests, you shouldn't look at the `/etc/X11/xorg.conf.d/40-libinput.conf` (those config were never add there), but in the logs to see if the configs are being loaded. And it definitively is being loaded in my config.

Now, how this works actually I also have no idea.
