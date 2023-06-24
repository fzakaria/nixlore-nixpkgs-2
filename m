From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Sat, 24 Jun 2023 04:36:42 +0000
Message-ID: <212930.c1605262910@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1605262910
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs It's a common situation for me when downloading large tarballs, nix can't unpack it and just crashes with an out of space error. The solution for me is to increase the RuntimeDirectorySize. Most distributions are systemd based and will probably have the same issue. One of the main reasons to use torrents is to distribute large files.
