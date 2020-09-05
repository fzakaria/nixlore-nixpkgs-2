From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc job fails on release
Date: Sat, 05 Sep 2020 18:47:10 +0000
Message-ID: <97170.c687647515@nixpkgs.nixlore.dev>
In-Reply-To: <97170@nixpkgs.nixlore.dev>
References: <97170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97170#issuecomment-687647515
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed https://github.com/NixOS/nixpkgs/commit/f30e80ba9ba2562a24310c5aed88ec1399a7d5e5. Even when `hackage-packages.nix` is auto-generated we don't cause any issues by editing it manually since it just gets overwritten. But we do need to make hackage2nix not set `hydraPlatforms` to none on things that are in `release.nix`.
