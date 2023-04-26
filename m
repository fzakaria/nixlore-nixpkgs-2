From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpv: 1.0.1 -> 1.0.3
Date: Wed, 26 Apr 2023 17:36:51 +0000
Message-ID: <226422.c1523808129@nixpkgs.nixlore.dev>
In-Reply-To: <226422@nixpkgs.nixlore.dev>
References: <226422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226422#issuecomment-1523808129
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this breaks some reverse dependencies:
```
6 packages failed to build:
jellyfin-mpv-shim jellyfin-mpv-shim.dist plex-mpv-shim plex-mpv-shim.dist sublime-music sublime-music.dist

6 packages built:
hydrus hydrus.doc python310Packages.mpv python310Packages.mpv.dist python311Packages.mpv python311Packages.mpv.dist
```
