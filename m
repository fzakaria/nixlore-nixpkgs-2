From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboard: fix compile with poppler >= 22.01
Date: Sat, 16 Apr 2022 22:59:44 +0000
Message-ID: <168347.c1100767309@nixpkgs.nixlore.dev>
In-Reply-To: <168347@nixpkgs.nixlore.dev>
References: <168347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168347#issuecomment-1100767309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new patch fixes build. While we are preemptively pinning ffmpeg before the default changes to ffmpg_5? (I'm not too sure if I should do this or if this is a treewide operation which needs to be done)

Not sure if the default is changing anytime soon but I am not sure if preemptively pinning is such a good idea. I would revert it for now.
