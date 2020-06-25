From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 13:33:33 +0000
Message-ID: <91279.rc445561203@nixpkgs.nixlore.dev>
In-Reply-To: <91279.rc445441595@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.rc445441595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445561203
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/default.nix b/pkgs/development/tools/haskell/haskell-language-server/default.nix
> @@ -0,0 +1,67 @@
> +{ mkDerivation, fetchgit

Yes, I cloned the github repos and used cabal2nix to get those, but I also had to edit it a bit (e.g. change src, add git dependency)

I believe that those packages will be updated by 
1. Changing git rev
2. Manual trial/error process as any other nixpkgs package

Though the forked `ghcide` might disappear.

HLS is quite unstable, so I'm not ready to automate it (yet).

I will document how those files where written at the top of each
