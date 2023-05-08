From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcjs: misc fixes
Date: Mon, 08 May 2023 23:09:34 +0000
Message-ID: <230673.c1539178282@nixpkgs.nixlore.dev>
In-Reply-To: <230673@nixpkgs.nixlore.dev>
References: <230673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230673#issuecomment-1539178282
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier Thanks!

Since this is changing pkgs/development/haskell-modules/configuration-common.nix, I think it'd be safer to have this go into `haskell-updates`.

Maybe @dfordivam would be able to review this?

I haven't actually tried compiling the GHCJS-related changes here, but everything seems reasonable to me.
