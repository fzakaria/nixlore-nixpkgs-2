From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.packDir: fix build in absence of pname
Date: Tue, 04 Oct 2022 23:07:01 +0000
Message-ID: <194483.c1267700529@nixpkgs.nixlore.dev>
In-Reply-To: <194483@nixpkgs.nixlore.dev>
References: <194483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194483#issuecomment-1267700529
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto It allows my `nix build` to get past evaluating the vim plugins derivation, but I'm running into other issues building my full configuration on current nixpkgs so I can't actually test the results. Still, the diff is pretty trivial.
