From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.fetchgit not deterministic when fetching submodules
Date: Wed, 14 Oct 2020 21:14:33 +0000
Message-ID: <100498.c708663852@nixpkgs.nixlore.dev>
In-Reply-To: <100498@nixpkgs.nixlore.dev>
References: <100498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100498#issuecomment-708663852
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to remove the `.git/objects/info/packs` and `.git/objects/pack` files here:
https://github.com/NixOS/nixpkgs/blob/d74573d8ae6f02ef0ac1299c862d1b762ba0aad1/pkgs/build-support/fetchgit/nix-prefetch-git#L244-L247
