From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.game-music-emu: fix build
Date: Wed, 21 Sep 2022 12:43:45 +0000
Message-ID: <192228.c1253656019@nixpkgs.nixlore.dev>
In-Reply-To: <192228@nixpkgs.nixlore.dev>
References: <192228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192228#issuecomment-1253656019
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm:

1. build is failing at master:
![image](https://user-images.githubusercontent.com/5861043/191506764-b6c5b1a4-61fd-47ba-b003-239f52b3c652.png)

2. this PR fixes: `nix build .#pkgsMusl.game-music-emu`
