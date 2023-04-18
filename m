From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add new OCaml package `opam-0install` and all its dependencies
Date: Tue, 18 Apr 2023 07:16:11 +0000
Message-ID: <226748.c1512568409@nixpkgs.nixlore.dev>
In-Reply-To: <226748@nixpkgs.nixlore.dev>
References: <226748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226748#issuecomment-1512568409
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we make opam-0install depend on opam-0install-cudf instead of the contrary? This would make .../opam-0install/default.nix depend on .../opam-0install/cudf.nix

You can see the same thing in `irmin`, `default.nix` depends on `ppx.nix`, so this is a fine solution.

For the other questions I will have to defer to the more experienced @vbgl
