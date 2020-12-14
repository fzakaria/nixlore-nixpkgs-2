From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkd.privacy test broken by systemd 247 upgrade
Date: Mon, 14 Dec 2020 18:57:21 +0000
Message-ID: <106858.c744641616@nixpkgs.nixlore.dev>
In-Reply-To: <106858@nixpkgs.nixlore.dev>
References: <106858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-744641616
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The archlinux folks have cherry-picked some commits, maybe that helps? https://github.com/archlinux/svntogit-packages/commits/packages/systemd/trunk

To be honest I'm kind of glad that this means systemd 247 hasn't made it to the nixos-unstable channel yet, because that contained some other really annoying breakages (which are fixed in 247.1), oh my...
