From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pithos: add gdk-pixbuf2.0 dependency, update maintainers
Date: Tue, 21 Feb 2023 15:52:17 +0000
Message-ID: <217273.c1438714064@nixpkgs.nixlore.dev>
In-Reply-To: <217273@nixpkgs.nixlore.dev>
References: <217273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217273#issuecomment-1438714064
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because `pythonPackages` was set to `python3Packages` in `all-packages.nix`: https://github.com/NixOS/nixpkgs/blob/4c5c82e9cdb35494ae243ffe42f156269904d457/pkgs/top-level/all-packages.nix#L32374

If you remove that line from `all-packages.nix`, ofborg-eval will succeed.
