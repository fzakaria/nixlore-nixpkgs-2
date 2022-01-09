From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] haskellPackages: update stackage and hackage
Date: Sun, 09 Jan 2022 08:11:14 +0000
Message-ID: <153536.c1008249814@nixpkgs.nixlore.dev>
In-Reply-To: <153536@nixpkgs.nixlore.dev>
References: <153536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153536#issuecomment-1008249814
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/cdepillabout/nix-haskell-updates-status/blob/3e8dc712f1ad827248dcef5b4171f02a736bf598/README.md, it looks like the following problems still exist:

- `ghcup` is failing because of a problem with `streamly`: https://hydra.nixos.org/build/163224645
- `neuron`, `neuron-notes`, and `reflex-dom` are all failing because of a problem with `reflex-dom-core`: https://hydra.nixos.org/build/163226546

@maralorn

Other than these two problems, this branch seems to be ready to be merged in.
