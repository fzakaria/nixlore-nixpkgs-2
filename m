From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note/warning about wipefs if older filesystem signatures were left during installation
Date: Thu, 06 Oct 2022 19:08:17 +0000
Message-ID: <193929.c1270559666@nixpkgs.nixlore.dev>
In-Reply-To: <193929@nixpkgs.nixlore.dev>
References: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929#issuecomment-1270559666
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk  So maybe, only a link to ArchLinux's wiki about partitioning or Gentoo's wiki, nonetheless, there isn't much specific information as I wrote in my commit, specifically concerning making a FAT partition after a ZFS pool (which was destroyed with `zpool destroy <pool_name>`) but I understand your point about the fact that we should not reinvent the wheel and have to maintain it in the manual.

The issue I ran into was however a bit too precise, not general enough to be fixed by browsing those wiki pages, I had to discuss around in Matrix NixOS until someone had the idea of checking the signature with `wipefs -a`.
