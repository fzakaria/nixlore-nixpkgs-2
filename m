From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: 1.2.6 -> 2.0.1
Date: Sat, 19 Dec 2020 17:25:44 +0000
Message-ID: <107194.c748501379@nixpkgs.nixlore.dev>
In-Reply-To: <107194@nixpkgs.nixlore.dev>
References: <107194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107194#issuecomment-748501379
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might consider treewide rename `libtorrentRasterbar` - > `libtorrent-rasterbar` to match the upstream name, but that's just an idea (and maybe for another PR).

Also we could rename `2.0/default.nix` to `default.nix` and 1.2/default.nix` to `1.2.nix` while the latter will just call the former and  override the `version` and `src` attributes. (But that's only when these two files are very very similar to each other, I have not checked the other contents).
