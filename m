From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add enableParallelBuilding's to bootstrap packages so hashes stay the same
Date: Sun, 15 May 2022 13:40:51 +0000
Message-ID: <172962.c1126944692@nixpkgs.nixlore.dev>
In-Reply-To: <172962@nixpkgs.nixlore.dev>
References: <172962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172962#issuecomment-1126944692
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivations which use meson or cmake or ninja also need to have this set explicitly for nix to not change the hashes

A proper solution would be to add the attr when meson or cmake or ninja are in nativeBuildInputs
