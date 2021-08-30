From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Mon, 30 Aug 2021 13:11:18 +0000
Message-ID: <136107.c908330274@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-908330274
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > libglvnd-meson: same as libglvnd but built with meson @primeos
> 
> > Why not do it in the main package?
> 
> Also +1 for that. Switching `libglvnd` over to Meson was already on my TODO list but I didn't get around to it yet.

Ok, I moved the meson derivation to the main one.
