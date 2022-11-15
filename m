From: "K1aymore" <K1aymore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] minecraftServers: add Fabric modloader
Date: Tue, 15 Nov 2022 13:40:35 +0000
Message-ID: <199893.c1315325845@nixpkgs.nixlore.dev>
In-Reply-To: <199893@nixpkgs.nixlore.dev>
References: <199893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199893#issuecomment-1315325845
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyooru for the Fabric servers I just changed the version number in the URL for each version, although since it's literally just changing part of the url it should be pretty easy to automatically check for newer versions and update it. I could try to add some code for that into [update.py](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/minecraft-servers/update.py).

That repo looks pretty nice, and it should be pretty easy to add the Fabric servers because the different mods are already in separate folders. We should probably do the same sort of thing here, so I'll add a PR over there and then maybe update the PR over here to be similar.
