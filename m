From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: configuration-common.nix -> overrides.nix
Date: Wed, 19 May 2021 12:33:58 +0000
Message-ID: <123647.c844060924@nixpkgs.nixlore.dev>
In-Reply-To: <123647@nixpkgs.nixlore.dev>
References: <123647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123647#issuecomment-844060924
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about changing `configuration` to `overrides` then , e.g., `overrides-common.nix` ? I wouldn't say it's purely cosmetic since the goal is to help onboard new users (I wont argue for hackage-packages.nix since i know it requires heavier frefactoring). And because the documentation is being written maybe on the contrary now is a good time to rename things ? Especially if big changes are on the roadmap ? I have no idea, but I imagine there could be plans to  hackage-packages.nix per ghc version or broken overrides at least, which could justify a new folder hierarchy etc.

As per the videos, you probably refer to https://www.youtube.com/watch?v=KLhkAEk8I20, 1200 views is impressive but maybe it's already outdated since the update hackage process changed in the last few weeks already. I wouldn't let these slow down changes as in practice few users update the haskell ecosystem because it's so bothersome. I would venture it's mostly by the fantastic four in the linked thread ;)
