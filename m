From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge: 2.0.5 -> 2.1.1
Date: Sun, 14 Aug 2022 14:06:55 +0000
Message-ID: <184682.r1072088348@nixpkgs.nixlore.dev>
In-Reply-To: <184682@nixpkgs.nixlore.dev>
References: <184682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184682#pullrequestreview-1072088348
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Was able to run `deluged` via the NixOS module and then connect to it from the `deluge` GUI (over network). Seems to be working with no issues. Also successfully built the daemon with libtorrent 2 via override (support [seems to be experimental](https://dev.deluge-torrent.org/ticket/3455) at this point).

Result of `nixpkgs-review pr 184682` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- deluge (deluge-2_x ,deluge-gtk)
- deluged

Reviewed-by: DeeUnderscore <DeeUnderscore@users.noreply.github.com>
