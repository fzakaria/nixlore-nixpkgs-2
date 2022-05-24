From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xorg.xorgserver: 1.20.13 -> 21.1.3"
Date: Tue, 24 May 2022 20:21:50 +0000
Message-ID: <174140.c1136394750@nixpkgs.nixlore.dev>
In-Reply-To: <174140@nixpkgs.nixlore.dev>
References: <174140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174140#issuecomment-1136394750
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> However, there's a newer release of xorg-server-1.20.14, but the affected people haven't tested it (yet), so I can't be confident that it didn't backport the regression. (There is some modesetting change.) You can try https://github.com/vcunat/nixpkgs/commits/p/xorg-server_bump

Can confirm reverting to xorg-server-1.20.14 is solving the issue for me.
