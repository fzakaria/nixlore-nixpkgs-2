From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minecraftServers: add Fabric modloader
Date: Tue, 15 Nov 2022 11:49:00 +0000
Message-ID: <199893.c1315198711@nixpkgs.nixlore.dev>
In-Reply-To: <199893@nixpkgs.nixlore.dev>
References: <199893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199893#issuecomment-1315198711
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs, @K1aymore!

Currently, all Minecraft servers released in nixpkgs are automatically updated using [minecraft-servers/update.py](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/minecraft-servers/update.py). Did you use any code to generate the servers.json? if so, it would be great if you could add it to the folder.

If the forge servers don't work, it's best to just remove them.

I'm also maintaining the snapshots and some modded versions in [my nix-minecraft-servers repo](https://github.com/jyooru/nix-minecraft-servers). I need to update the servers in nixpkgs with my changes for a while now - jyooru/nix-minecraft-servers#62. If you'd like, you could open a PR there for when I merge the packages in that repository back into nixpkgs.
