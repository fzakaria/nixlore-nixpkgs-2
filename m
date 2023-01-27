From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 27 Jan 2023 11:17:33 +0000
Message-ID: <212930.c1406359832@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1406359832
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested a few more torrents with aria2 and it looks like it doesn't suffer like I thought it would. Though there are some torrents which aria2 cannot find peers for, and that transmission can, given the same magnet link. I will try it again, and redo this PR with a modular backend, which allows the torrent client used to be selectable by string, defaulting to aria2.
