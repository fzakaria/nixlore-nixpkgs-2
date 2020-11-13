From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.3 crashes
Date: Fri, 13 Nov 2020 21:36:42 +0000
Message-ID: <103680.c727047103@nixpkgs.nixlore.dev>
In-Reply-To: <103680@nixpkgs.nixlore.dev>
References: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680#issuecomment-727047103
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would probably help to `gdb` the nextcloud-client, but I have no clue how this works in Nix.

(`nix-build -E 'with import <nixpkgs> {}; enableDebugging nextcloud-client'`, as suggested in the [Forum](https://discourse.nixos.org/t/debug-symbols-for-nix-shell-and-nix-build/804/2), doesn't work.)
