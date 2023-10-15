From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: drop failing test on darwin
Date: Sun, 15 Oct 2023 22:21:31 +0000
Message-ID: <258647.c1763520074@nixpkgs.nixlore.dev>
In-Reply-To: <258647@nixpkgs.nixlore.dev>
References: <258647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258647#issuecomment-1763520074
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest and the cheapest way would be to shallow clone nixpkgs, undo the change of this PR, and `nix-build -A igraph`.
