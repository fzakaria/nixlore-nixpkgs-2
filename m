From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: http -> https
Date: Sun, 22 Nov 2020 23:09:31 +0000
Message-ID: <104507.r536126425@nixpkgs.nixlore.dev>
In-Reply-To: <104507@nixpkgs.nixlore.dev>
References: <104507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104507#pullrequestreview-536126425
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's still better to use https. I even think MITM is still a concern if hydra would be a target of such attack. Even though the fact that diff is only in protocol doesn't mean such attack can't happens if the future (only that it has not happened yet). If hydra would be given a fake source (by any type of man in the middle or man on the side) it would happily cash the build result and distribute it via binary cache for given derivation.

- [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A steam` works locally
- [x] diff looks ok

Reviewed-by: turboMaCk <turboMaCk@users.noreply.github.com>
