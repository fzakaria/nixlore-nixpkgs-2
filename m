From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: fix building with shaderc 2020.2
Date: Sat, 17 Oct 2020 11:59:11 +0000
Message-ID: <100818.c710865249@nixpkgs.nixlore.dev>
In-Reply-To: <100818@nixpkgs.nixlore.dev>
References: <100818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100818#issuecomment-710865249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The results of reverting "shaderc: 2019.1 -> 2020.2". Removing a patch also fixes building so I decided to change this PR to do this.

Result of `nixpkgs-review pr 100818` [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

- celluloid (gnome-mpv)
- curseradio
- jellyfin-mpv-shim
- jftui
- libplacebo
- minitube
- mpc-qt
- mpv (mpv-with-scripts)
- mpv-unwrapped
- mpvScripts.mpris
- plex-media-player
- plex-mpv-shim
- python37Packages.mpv
- python38Packages.mpv
- qimgv
- shaderc
- somafm-cli
- sublime-music
- tuijam
