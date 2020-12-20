From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: 1.2.6 -> 2.0.1
Date: Sun, 20 Dec 2020 14:11:20 +0000
Message-ID: <107194.c748612884@nixpkgs.nixlore.dev>
In-Reply-To: <107194@nixpkgs.nixlore.dev>
References: <107194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107194#issuecomment-748612884
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! So did it build anything? I'm a bit confused because it doesn't list libtorrentRasterbar-1_1_x. Just out of curiousity: can you try running something like:
```
NIXPKGS_ALLOW_BROKEN=1 nix build -f https://github.com/petabyteboy/nixpkgs/archive/feature/libtorrentrasterbar-1-2-11.tar.gz deluge
NIXPKGS_ALLOW_BROKEN=1 nix build -f https://github.com/petabyteboy/nixpkgs/archive/feature/libtorrentrasterbar-1-2-11.tar.gz qbittorrent
```
