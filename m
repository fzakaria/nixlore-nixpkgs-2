From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.03] fontforge: 20190413 -> 20200314
Date: Mon, 20 Jul 2020 14:54:25 +0000
Message-ID: <93496.r451685045@nixpkgs.nixlore.dev>
In-Reply-To: <93496@nixpkgs.nixlore.dev>
References: <93496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93496#pullrequestreview-451685045
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I just successfully built `fontforge-gtk` and I verified that `pkgs/development/libraries/libuninameslist/default.nix` and `pkgs/tools/misc/fontforge/default.nix` have the same content as in e9848d11ad038d4077948f14986496ccb14e11bc, so I think this backport is safe to go.

Also `fontforge` afaik only ever generates fontfiles for other derivations, so no concerns about breaking reverse dependencies from my side.

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
