From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages311.pysha3: replace with safe-pysha3
Date: Fri, 19 May 2023 14:51:58 +0000
Message-ID: <232845.c1554709681@nixpkgs.nixlore.dev>
In-Reply-To: <232845@nixpkgs.nixlore.dev>
References: <232845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232845#issuecomment-1554709681
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also remove `python3Packages.manticore` (and its dependency `python3Packages.wasm`) from nixpkgs:

https://github.com/NixOS/nixpkgs/blob/5dcb4a7ab75229fcd4b98e9cc84f21ac63787f12/pkgs/development/python-modules/wasm/default.nix#L11
