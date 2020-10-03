From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdirsyncer metasync fails copying displayname to local store
Date: Sat, 03 Oct 2020 19:44:42 +0000
Message-ID: <99015.c703155591@nixpkgs.nixlore.dev>
In-Reply-To: <99015@nixpkgs.nixlore.dev>
References: <99015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99015#issuecomment-703155591
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I believe this is an NixOS bug is that I'm using `vdirsyncer metasync` successfully on an Arch Linux machine, but it does not work in NixOS. It seems like the `vdirsyncer` packages for NixOS are in a weird state right now, and I can't really tell if it's actually up-to-date. Maybe we should just unify both

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/vdirsyncer/stable.nix
and
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/vdirsyncer/default.nix

into a single `vdirsyncer/default.nix` and update it to the latest version?
