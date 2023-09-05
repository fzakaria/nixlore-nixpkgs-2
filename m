From: "chrisguida" <chrisguida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 23.05.2 -> 23.08
Date: Tue, 05 Sep 2023 22:50:13 +0000
Message-ID: <253310.c1707410908@nixpkgs.nixlore.dev>
In-Reply-To: <253310@nixpkgs.nixlore.dev>
References: <253310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253310#issuecomment-1707410908
X-GitHub-Login: chrisguida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to replace this vanilla python hashbang with the hashbang that points to the python in the nix store, not sure how to actually do this in the build: https://github.com/ElementsProject/lightning/blob/master/plugins/clnrest/clnrest.py#L1
