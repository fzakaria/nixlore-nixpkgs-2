From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.logitech.wireless.enableGraphical should also add the user to the uinput
Date: Tue, 11 Oct 2022 13:43:34 +0000
Message-ID: <191303.c1274708337@nixpkgs.nixlore.dev>
In-Reply-To: <191303@nixpkgs.nixlore.dev>
References: <191303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191303#issuecomment-1274708337
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can't do it automatically but a users option like in
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/weylus.nix
can be done

the uinput enabling should be added to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/logitech.nix
