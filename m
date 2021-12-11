From: "cherusk" <cherusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv6l-linux sd images not building anymore
Date: Sat, 11 Dec 2021 13:59:06 +0000
Message-ID: <149904.c991653514@nixpkgs.nixlore.dev>
In-Reply-To: <149904@nixpkgs.nixlore.dev>
References: <149904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149904#issuecomment-991653514
X-GitHub-Login: cherusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns if I run without the channel, I'm getting:

`nix-build  -I nixos-config=./nixos/modules/installer/sd-card/sd-image-raspberrypi.nix -A config.system.build.sdImage --argstr system armv6l-linux`

I tried to follow the docs as close as possible: https://nixos.wiki/wiki/User:Samueldr/NixOS_on_ARM#Compiling_through_QEMU
