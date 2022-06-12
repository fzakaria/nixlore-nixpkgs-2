From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Sun, 12 Jun 2022 18:33:30 +0000
Message-ID: <101281.c1153256068@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-1153256068
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this issue, with both an xbox 360 controller with the wireless adapter as well with an 8Bitdo SN30+ in both wired and wireless mode.

Starting steam with any of these already connected works, but if one gets connected after starting steam (or worse - shortly disconnects while playing) it will not be reconnected until a Steam restart.

However, with a Steam Controller hotplugging works just fine!

This happens with Steam Big Picture mode (and also in games, but I guess Big Picture mode is more readily reproducable).   
I assume I am doing something wrong as others have it fixed, is this really no longer an issue for others? Happy for any pointers and to assist in debugging.

(my config is at https://git.sr.ht/~oro/nixos-configuration/tree/41257548899925a5afcc00d3ab18e0646d994cb0/hosts/OroPC/configuration.nix in case it is needed, i am currently on `22.11pre384129.e0169d7a9d3 (Raccoon)`)
