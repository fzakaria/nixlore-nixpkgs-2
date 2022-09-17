From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetch-cargo-tarball: allow use index mirror
Date: Sat, 17 Sep 2022 16:33:55 +0000
Message-ID: <178964.c1250100989@nixpkgs.nixlore.dev>
In-Reply-To: <178964@nixpkgs.nixlore.dev>
References: <178964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178964#issuecomment-1250100989
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be really nice to have a variable in here cargoCratesMirrors or something, with the default just being the 1 true canonical value, and have the cargo fetcher read it from mirrors.nix. Then in your nixpkgs branch you check-in another mirror to this list and the rest "just works", since the fetcher reads this and sets it in an impure env var automatically.

I didn't understand how it works. Do I need to add the mirror to the file everytime when I want to build a rust package?
