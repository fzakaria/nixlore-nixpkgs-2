From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: burpsuite - Failed to load module "canberra-gtk-module" and bump version to 2023.10
Date: Sun, 17 Dec 2023 23:36:53 +0000
Message-ID: <253521.c1859324453@nixpkgs.nixlore.dev>
In-Reply-To: <253521@nixpkgs.nixlore.dev>
References: <253521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253521#issuecomment-1859324453
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rbrewer123 @D3vil0p3r sorry for the delay, i wasn't in the maintainer list when this was created. can you try with `LD_LIBRARY_PATH` set to a directory that has `libgtk-x11`? this works fine on "native" nixos. if this works i can wrap it into the update. i'll be looking at pushing the update sometime this week - i already have the update packaged locally but i was preoccupied over the weekend.
