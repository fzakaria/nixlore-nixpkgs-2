From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon-init-db.service fails with glibc 2.34
Date: Sat, 16 Apr 2022 11:51:18 +0000
Message-ID: <167433.c1100647442@nixpkgs.nixlore.dev>
In-Reply-To: <167433@nixpkgs.nixlore.dev>
References: <167433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167433#issuecomment-1100647442
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my suspicion is that the mixing of the two glibc caused the problem for me as well. I also saw the error an a setup that used Mastodon from nixos-unstable, but the remainder of the OS from 21.11. So I suppose my setup was at fault here :)
