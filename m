From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Tue, 13 Oct 2020 13:37:47 +0000
Message-ID: <99956.c707744274@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-707744274
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this does not fix it for me. `NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz nix-shell -p 'electrum' --run electrum` still has the same error. Kile fails as well, on the other side Git-cola works.
