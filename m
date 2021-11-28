From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some nixos-rebuild lints
Date: Sun, 28 Nov 2021 19:37:11 +0000
Message-ID: <147449.r817250697@nixpkgs.nixlore.dev>
In-Reply-To: <147449@nixpkgs.nixlore.dev>
References: <147449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147449#pullrequestreview-817250697
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested by checking out my system revision and applying this as a patch
`git apply - <<< $(curl https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/147449.patch)`

and rebuilding `nix build ".#nixos-rebuild" && sudo ./result/bin/nixos-rebuild switch -I nixpkgs=$(pwd)`

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
