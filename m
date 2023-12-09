From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Sat, 09 Dec 2023 20:53:41 +0000
Message-ID: <243312.r1773849401@nixpkgs.nixlore.dev>
In-Reply-To: <243312@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#pullrequestreview-1773849401
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How about moving this from `pkgs/tools/misc/pineflash/default.nix` to `pkgs/by-name/pi/pineflash/package.nix`? Then you don't need to change `pkgs/top-level/all-packages.nix`.
