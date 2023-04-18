From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nova: init at 3.6.2
Date: Tue, 18 Apr 2023 13:38:34 +0000
Message-ID: <226840.c1513177086@nixpkgs.nixlore.dev>
In-Reply-To: <226840@nixpkgs.nixlore.dev>
References: <226840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226840#issuecomment-1513177086
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add the package to `pkgs/top-level/all-packages.nix`.

The PR is currently a no-op, in the sense that `nix build .#nova` or `nix-build -A nova` won't even evaluate the package. Hence, ofborg-eval won't be able to show you the errors to be fixed.
