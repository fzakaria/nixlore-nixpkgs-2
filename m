From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petrinizer: fix build
Date: Thu, 06 May 2021 08:42:07 +0000
Message-ID: <121830.r653128692@nixpkgs.nixlore.dev>
In-Reply-To: <121830@nixpkgs.nixlore.dev>
References: <121830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121830#pullrequestreview-653128692
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

I guess it would be nice if we could move pkgs/applications/science/logic/petrinizer/default.nix to one of our non-hackage-packages in pkgs/development/haskell-modules/non-hackage-packages.nix, but that's probably too much work for this PR.

@GrahamcOfBorg build petrinizer

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
