From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Tue, 11 Oct 2022 15:33:47 +0000
Message-ID: <182966.c1274890441@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1274890441
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora Well, I guess your keyboard name is something like "Microsoft Natural® Ergonomic Keyboard 4000", not `AT Translated Set 2 keyboard` 😄 
Please, use the name from `udevadm info --attribute-walk /dev/input/event10 | grep 'ATTRS{name}'`
