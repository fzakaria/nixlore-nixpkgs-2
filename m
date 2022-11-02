From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 build of NixOS appears to be broken (boots to console and then black screen; green LED flashes twice intermittently)
Date: Wed, 02 Nov 2022 13:25:02 +0000
Message-ID: <191095.c1300402999@nixpkgs.nixlore.dev>
In-Reply-To: <191095@nixpkgs.nixlore.dev>
References: <191095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191095#issuecomment-1300402999
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ibootstrapper if I understand correctly you're taking about building a custom sd-image with Nix? This is indeed possible, see [here](https://github.com/RyanGibb/nixos/blob/master/hosts/sd-image/default.nix) for an example. You can build it with `nix build '/etc/nixos#nixosConfigurations.iso.config.system.build.isoImage`. You can even configure a WiFI password for the image so you can SSH in wirelessly without the need to connect a display.
