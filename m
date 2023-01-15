From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc.withPackages: install documentation to -with-packages output
Date: Sun, 15 Jan 2023 05:26:24 +0000
Message-ID: <210762.rc1070505283@nixpkgs.nixlore.dev>
In-Reply-To: <210762.patch.727491cd9576@nixpkgs.nixlore.dev>
References: <210762@nixpkgs.nixlore.dev> <210762.patch.727491cd9576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210762#discussion_r1070505283
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -4,6 +4,7 @@
>  # platform that has NCG support
>  , useLLVM ? false
>  , withHoogle ? false
> +, installDocumentation ? true

Could you add a comment on this option?  Maybe just the same text from the release-notes file?
