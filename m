From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Wed, 16 Mar 2022 00:40:44 +0000
Message-ID: <164016.rc827524669@nixpkgs.nixlore.dev>
In-Reply-To: <164016.rc827418927@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.rc827418927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r827524669
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1163,7 +1163,12 @@
>    ./system/boot/stage-1.nix
>    ./system/boot/stage-2.nix
>    ./system/boot/systemd.nix
> +  ./system/boot/systemd-coredump.nix

I agree -- if we're splitting systemd into related modules, they should all go under an umbrella `systemd` directory.
