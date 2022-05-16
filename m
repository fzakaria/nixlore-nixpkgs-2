From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Mon, 16 May 2022 15:40:41 +0000
Message-ID: <168954.c1127830924@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1127830924
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy ~~confusingly this didn't fix the autoloads problem I described. If I install haskell-mode for instance with this issues code, I still get an error because the haskell-doc autoload doesn't happen.~~

It looks like this does fix https://github.com/nix-community/emacs-overlay/issues/212 and I just misunderstood whether my flake based config had a version of nixpkgs that included the commit in this PR.
