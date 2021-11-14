From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmscout-server: Remove optional dependency mapnik
Date: Sun, 14 Nov 2021 11:57:47 +0000
Message-ID: <145756.c968276500@nixpkgs.nixlore.dev>
In-Reply-To: <145756@nixpkgs.nixlore.dev>
References: <145756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145756#issuecomment-968276500
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it not be kept as a non-default option?

It could, but I'm not convinced that the added complexity is worth it. In particular, the code to make it optional would be 'speculative', as there is no way to test it while mapnik is broken.

If someone actually wants to run osmscout-server on nixos with the mapnik backend, hopefully they will let us know by creating an issue or PR. Until then, I'm inclined to keep things as simple and maintainable as possible.
