From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fixup, remove skia from store
Date: Sat, 08 Oct 2022 22:11:39 +0000
Message-ID: <194982.c1272405241@nixpkgs.nixlore.dev>
In-Reply-To: <194982@nixpkgs.nixlore.dev>
References: <194982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194982#issuecomment-1272405241
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched in the build folder in all build artifacts of neovide for the path to sources (/nix/store/...-source). I created a build folder with nix-shell but nix-build -K should also be okay.
