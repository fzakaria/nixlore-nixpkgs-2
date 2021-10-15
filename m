From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connect-tunnel: init at 12.41.01005
Date: Fri, 15 Oct 2021 22:11:03 +0000
Message-ID: <141373.c944758503@nixpkgs.nixlore.dev>
In-Reply-To: <141373@nixpkgs.nixlore.dev>
References: <141373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141373#issuecomment-944758503
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I found out that (with the dirty symlinks) the VPN part of this program doesn't work. I have no idea why. It seems it's going to connect, but at the final step at doesn't, it's "disconnected" and there is no prompt explaining why.
Here are the logs from the program:
[ConnectTunnel-20211015_at_235346.txt](https://github.com/NixOS/nixpkgs/files/7356212/ConnectTunnel-20211015_at_235346.txt)
