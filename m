From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 27 Nov 2023 17:54:38 +0000
Message-ID: <254405.c1828339889@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1828339889
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't home-manager be able to do the same? One of the `nixpkgs` definitions would win (home-manager's?).
Perhaps if we end up doing something like this, it should be `nixos-nixpkgs` or `system-nixpkgs` instead of just `nixpkgs`. That way home-manager can do the same (e.g. `home-nixpkgs`) without conflict.
Still a bit misleading though, because the actual system may have overlays, which are not included in the `system-nixpkgs` flakeref.
