From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Black Box terminal & Marble library
Date: Mon, 29 Aug 2022 18:08:15 +0000
Message-ID: <188609.c1230676896@nixpkgs.nixlore.dev>
In-Reply-To: <188609@nixpkgs.nixlore.dev>
References: <188609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188609#issuecomment-1230676896
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further thinking, I think it’s better to wait with packaging this until it’s more stable. Right now the Nix build inexplicably crashes sometimes due to garbage padding values, and the patch used by @mitchmindtree’s packaging seems to fix only some of the instances of this. In particular, this version crashes most of the time when the window is right-clicked. Additionally, @jtojnar has pointed out that it’s bad practice to override versions of packages in all-packages.nix, and that a PR is currently pending that seeks to introduce the needed version to nixpkgs. It could also be expected that upon stabilization of Black Box the ddeveloper might consider merging Marble’s WIP branch.
