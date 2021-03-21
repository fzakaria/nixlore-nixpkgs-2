From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .pad folder when making torrents in qbittorrent-4.3.3 (unstable)
Date: Sun, 21 Mar 2021 21:10:08 +0000
Message-ID: <117130.c803660466@nixpkgs.nixlore.dev>
In-Reply-To: <117130@nixpkgs.nixlore.dev>
References: <117130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117130#issuecomment-803660466
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the 'optimise alignment' option has been removed since 4.3.1 I think and turning it on causes it. The new 'Torrent Type' option defaults to 'Hybrid' resulting in the creation of these files, setting it to V1 prevents creation of such files. Not a nixpkgs issue closing it
