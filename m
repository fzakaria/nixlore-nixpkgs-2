From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nvfetcher: move overrideCabal to configuration-nix.nix
Date: Wed, 09 Jun 2021 19:19:45 +0000
Message-ID: <126362.r680051704@nixpkgs.nixlore.dev>
In-Reply-To: <126362@nixpkgs.nixlore.dev>
References: <126362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126362#pullrequestreview-680051704
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please move the override to `configuration-nix.nix` where we keep overrides that are here to stay because they are required due to the nature of nix / nixpkgs.
