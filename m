From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Tue, 20 Dec 2022 05:09:13 +0000
Message-ID: <200977.c1358848702@nixpkgs.nixlore.dev>
In-Reply-To: <200977@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#issuecomment-1358848702
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good now! Thank you for bearing with us. One last thing before I merge: this does not build on aarch64 (see https://github.com/NixOS/nixpkgs/pull/200977/checks?check_run_id=10128726771 ). It looks due to upstream but unintended, so please mark it as broken like here
> 
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/eq10q/default.nix#L36
> 
> You can optionally report it upstream, and if they answer that aarch64 support is not in scope for the project, remove the broken attribute and restrict platforms to x86-64-linux only instead.

@symphorien added `aarch64-linux` as broken. However, I use an `aarch64-linux` machine pretty regularly, so am interested in adding support upstream if possible (and filed [this issue][1] related to it). I don't know how easy this will be, though, so maybe it will have to wait for another PR to nixpkgs.

[1]: https://github.com/Shizcow/dmenu-rs/issues/45

@AndersonTorres Anything holding up an approval?
