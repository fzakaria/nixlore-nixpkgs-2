From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11.settings is failing to build
Date: Thu, 15 Dec 2022 12:54:56 +0000
Message-ID: <206213.c1353020997@nixpkgs.nixlore.dev>
In-Reply-To: <206213@nixpkgs.nixlore.dev>
References: <206213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206213#issuecomment-1353020997
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same derivation builds fine here as well. @NinjaTrappeur are you building with the sandbox enabled? Could you try the flake interface? (`nix --extra-experimental-features 'nix-command flakes' build .#linuxPackages.nvidia_x11.settings`)

Would be nice to know why this is failing, but I guess in any case we can add `wayland` as an explicit dependency?
