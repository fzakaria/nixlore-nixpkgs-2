From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Tue, 03 Nov 2020 18:20:50 +0000
Message-ID: <101786.c721298323@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-721298323
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, it would be better (and maybe easier) to generate `llvmPackages` for each Chromium version then set https://github.com/NixOS/nixpkgs/blob/5eaf0d0d33c9926a98984bb1f0c43f44e0db5100/pkgs/applications/networking/browsers/chromium/default.nix#L25 to those versions.
