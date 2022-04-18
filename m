From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jesec-rtorrent: 0.9.8-r15 -> 0.9.8-r16
Date: Mon, 18 Apr 2022 22:26:09 +0000
Message-ID: <169236.c1101816143@nixpkgs.nixlore.dev>
In-Reply-To: <169236@nixpkgs.nixlore.dev>
References: <169236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169236#issuecomment-1101816143
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I do wish there was some way we could clean up the usage of `jesec-rtorrent` and `rtorrent-jesec` in top-level. Since the name of the packages have the `jesec-` prefix, I think it would make sense that `pkgs.jesec-rtorrent` would work, but that's the key of the set. Do you have any suggestions?
