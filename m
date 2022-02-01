From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Steam] Dota fails to launch after Jan 31 update
Date: Tue, 01 Feb 2022 01:01:25 +0000
Message-ID: <157614.c1026371672@nixpkgs.nixlore.dev>
In-Reply-To: <157614@nixpkgs.nixlore.dev>
References: <157614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157614#issuecomment-1026371672
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Adding `gnome2.pango` might fix the symptom but since the game is running in a steam runtime container, it shouldn't need any additional dependencies on top of steam. It appears the container is leaking? According to this [person running non-nixos distro](https://github.com/ValveSoftware/Dota-2/issues/2018#issuecomment-1026358565), they only get the `libpangoft` error when running `dota.sh` outside of steam.
