From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.3.1 -> 4.3.3
Date: Thu, 21 Jan 2021 09:58:40 +0000
Message-ID: <110296.c764520077@nixpkgs.nixlore.dev>
In-Reply-To: <110296@nixpkgs.nixlore.dev>
References: <110296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110296#issuecomment-764520077
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras, thank you.

Repository & changelogs show regular project update.

From relevant for maintenance:
4.3.3:

>   MACOS: QMake: Raise minimal macOS target version to 10.14 (glasses)

(qBittorrent normally uses `./configure && make && make install`, *afair* QMake are an alternative "unofficial" way to assemble the project.

>   LINUX: Use legacy 'data' directory only as a fallback (lbilli)
>   OTHER: Bump project requirement to C++17 (Chocobo1)

4.3.2:

>   OTHER: Drop support for building with libtorrent < 1.2.11 (Vladimir Golovnev)

They mean `libtorrent` that is `libtorrent-rasterbar`.

`libtorrent-rasterbar 2.0.2` is current. `petabyteboy` already switched the Nixpkgs (so also `qBittorrent`) to `libtorrent-rasterbar 2.0` a month ago, all seems great.
