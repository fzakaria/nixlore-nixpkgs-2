From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doggo: init at 0.5.4
Date: Tue, 16 Aug 2022 15:58:07 +0000
Message-ID: <186894.c1216835063@nixpkgs.nixlore.dev>
In-Reply-To: <186894@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894#issuecomment-1216835063
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two binaries produced inside `results/bin`. If `api` is not intended to be packaged, please use the subPackages field (For example - https://github.com/NixOS/nixpkgs/blob/488a120ca43a088f9dcc4ab00f17b80d0361569e/pkgs/servers/maddy/default.nix#L18)
