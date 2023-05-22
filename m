From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Mon, 22 May 2023 12:45:46 +0000
Message-ID: <222354.c1557156908@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1557156908
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the pointers; those seem like reasonable changes on their own merits and it's good that this could be implemented without a patch. I still worry, though, about people getting a bad experience serving from the Nix store out of the box in a way that fails silently and in ways that are hard to notice and understand unless you already know what's going on. Does anyone more Caddy-savvy know if it would be possible to maintain a smaller patch that just injects a Nix-specific plugin automatically? That might let us get the best of both worlds: `/nix/store` paths just work, and we don't have to maintain a fragile patch that pokes into the guts of the server.

I share your concern, and wonder if @mholt might be willing to chime in here.
