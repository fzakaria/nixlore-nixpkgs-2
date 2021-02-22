From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: set HOMEBREWDIR on macOS
Date: Mon, 22 Feb 2021 21:10:23 +0000
Message-ID: <112441.c783676581@nixpkgs.nixlore.dev>
In-Reply-To: <112441@nixpkgs.nixlore.dev>
References: <112441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112441#issuecomment-783676581
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't mind this, but I don't use macOS, so unmarking myself as a reviewer for this patch.

If mandoc is made to be a alternative to man-db for NixOS, I'd rather integration happen through a more appropriately named variable than `HOMEBREWDIR`. Use `NIX_*` if an environment variable is Nix-specific, or ideally an upstreamable solution could be figured out.
