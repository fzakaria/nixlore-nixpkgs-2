From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nfs-utils is out of date (and not trivial [for me] to upgrade)
Date: Tue, 16 Aug 2022 22:59:01 +0000
Message-ID: <186734.c1217253371@nixpkgs.nixlore.dev>
In-Reply-To: <186734@nixpkgs.nixlore.dev>
References: <186734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186734#issuecomment-1217253371
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work just fine for me, when not touching `sbindir`. so basically your diff, but without `--disable-sbin-override` and leaving `makeFlags` as is.
