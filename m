From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add options datadir, cachedir, logdir
Date: Sat, 17 Dec 2022 23:43:41 +0000
Message-ID: <206621.c1356500585@nixpkgs.nixlore.dev>
In-Reply-To: <206621@nixpkgs.nixlore.dev>
References: <206621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206621#issuecomment-1356500585
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are running jellyfin on the same server that has sensitive information and jellyfin leaks that information that's not something you can blame on not enabling enough systemd options or not understanding how those options work.
> If jellyfin breaks your system because it exhausts the space or inodes of /var/lib that is also not something that can be blamed on not enabling enough systemd options. That happens because someone didn't realized which options were significant and which options were security configuration theatre.

I'm not sure what exactly you are referencing to, e.g. your personal experience or `PrivateUsers` or the `*Mode` + `UMask` options.

Though, please, if there can be constructive information from this snarky (?) comment, elaborate :P
