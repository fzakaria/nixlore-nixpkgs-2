From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dxvk: 1.10.3 -> 2.0
Date: Fri, 16 Dec 2022 13:19:33 +0000
Message-ID: <200618.c1354755569@nixpkgs.nixlore.dev>
In-Reply-To: <200618@nixpkgs.nixlore.dev>
References: <200618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200618#issuecomment-1354755569
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Curiosity: Do we have this in store only for people to easily copy it inside their WINEPREFIX? We can't even use it with the `setup* --symlink` unless you add it to an impure directory like `hardware.opengl.extraPackages` or a FHS…

More or less, right now. The `bin` output makes the DLLs available if someone wants to write a derivation for a Windows game. I have a FFXIV one that does that, though I’m not sure about upstreaming it into nixpkgs.
