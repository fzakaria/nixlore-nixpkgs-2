From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: fix several issues
Date: Sat, 01 Aug 2020 17:22:42 +0000
Message-ID: <94454.r459591845@nixpkgs.nixlore.dev>
In-Reply-To: <94454@nixpkgs.nixlore.dev>
References: <94454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94454#pullrequestreview-459591845
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot.

I wonder whether we should move `ExecStartPost` out of the main unit into a separate unit, though, since using `runuser` to switch to the superuser screams "uuuugly!" to me :-D

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
