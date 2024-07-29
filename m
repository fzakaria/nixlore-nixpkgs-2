From: "blueOkiris" <blueOkiris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Fightcade
Date: Mon, 29 Jul 2024 04:55:33 +0000
Message-ID: <253698.c2254943159@nixpkgs.nixlore.dev>
In-Reply-To: <253698@nixpkgs.nixlore.dev>
References: <253698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253698#issuecomment-2254943159
X-GitHub-Login: blueOkiris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the roms folder and the wine prefix (i.e. the non-static things) for the install folder fightcade could point to ~/.fightcade/ROMs and ~/.fightcade/wine.

Then the package could download the .tar.xz, extract it, create a new .desktop, and download the json files into the emulator/ folder and that stuff can go in /nix/store. Don't know what to do about Fightcade requiring `/usr/bin/wine` to exist. Probably not best to have a soft link.

Idk really know how to make packages tho, but with what files go where and now the dependencies known, is it possible someone who knows what they're doing could write up a package expression?

Just happy I can play for now at least. Hopefully others who want to use Fightcade can get it working until I or someone else figures out the package.
