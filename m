From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux.stdenv: revert gcc11 update for x86_64-linux
Date: Mon, 27 Jun 2022 13:13:25 +0000
Message-ID: <175319.c1167337299@nixpkgs.nixlore.dev>
In-Reply-To: <175319@nixpkgs.nixlore.dev>
References: <175319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175319#issuecomment-1167337299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's more or less about having to break anything at all, especially since it's Nix we are talking about.

Some treewide changes can break things and that is not super great but okay. You can't test every change with over 50 000 packages beforehand and then the fallout should be cleaned up.
