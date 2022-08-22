From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Mon, 22 Aug 2022 00:46:44 +0000
Message-ID: <186963.c1221663417@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1221663417
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what patch we would want to have in nixpkgs for this. For one thing, I'm not actually convinced `powerUpCommands` really ought to be alongside `postBootCommands`. I feel like it probably only belongs in a systemd unit.
