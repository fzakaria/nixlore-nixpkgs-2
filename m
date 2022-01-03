From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.mkShell: NIX_ENFORCE_PURITY is set during shellHook, but not afterwards
Date: Mon, 03 Jan 2022 13:16:53 +0000
Message-ID: <153298.c1004084958@nixpkgs.nixlore.dev>
In-Reply-To: <153298@nixpkgs.nixlore.dev>
References: <153298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153298#issuecomment-1004084958
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs has long outgrown Nix's hardcoded behaviors. 
Nix should be a small kernel that enables reproducibility. All the complications around environment variables and shell initialization like you see in `nix-shell`'s implementation should be in Nixpkgs, which users can pin, allowing the Nixpkgs project to improve this logic while old code can use its pinned behavior.
