From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging pdfsizeopt
Date: Fri, 30 May 2025 13:42:54 +0000
Message-ID: <93334.c2922437798@nixpkgs.nixlore.dev>
In-Reply-To: <93334@nixpkgs.nixlore.dev>
References: <93334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93334#issuecomment-2922437798
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took me a while to get `ghostscript` 9.05 building, but now I've verified [my branch](https://github.com/jwillikers/nixpkgs/blob/pdfsizeopt/pkgs/by-name/pd/pdfsizeopt/package.nix) builds and runs.

I have opened PR #411166 for `tif22pnm`, the first dependency that's needed.
