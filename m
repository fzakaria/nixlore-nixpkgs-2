From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 12:15:52 +0000
Message-ID: <91279.rc445512951@nixpkgs.nixlore.dev>
In-Reply-To: <91279.rc445441595@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.rc445441595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445512951
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/default.nix b/pkgs/development/tools/haskell/haskell-language-server/default.nix
> @@ -0,0 +1,67 @@
> +{ mkDerivation, fetchgit

What do you mean by "update" ? 
My understanding is that thoses derivations depend on their github repositories, so updating means changing current revision. Anything else seems to be the "common" haskell nixpkgs infrastructure.
