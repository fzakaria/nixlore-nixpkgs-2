From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Mon, 20 Jan 2025 08:54:19 +0000
Message-ID: <229235.c2601793199@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-2601793199
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should've documented that better ;) - I *think* I just replaced all tty1 with tty2 in nixos/modules/services/wayland/cage.nix and set StandardOutput/StandardError to `journal+console` in there. I don't remember if that made all logging make it to the journal or that I could see it at the console on tty1 - I suspect the latter.
