From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: 1.2.6 -> 2.0.1
Date: Sat, 19 Dec 2020 15:37:23 +0000
Message-ID: <107194.c748489482@nixpkgs.nixlore.dev>
In-Reply-To: <107194@nixpkgs.nixlore.dev>
References: <107194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107194#issuecomment-748489482
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appearently 2.x _is_ backwards-compatible to previous versions when built with the right options, while the fix release 1.2.11 broke things that compiled with 1.2.6. So I updated deluge-2_x and qbittorrent both to libtorrent 2.0.x and removed libtorrent 1.2.x.
