From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc.withPackages: install documentation to -with-packages output
Date: Sun, 15 Jan 2023 16:35:53 +0000
Message-ID: <210762.rc1070636547@nixpkgs.nixlore.dev>
In-Reply-To: <210762.rc1070505283@nixpkgs.nixlore.dev>
References: <210762@nixpkgs.nixlore.dev> <210762.rc1070505283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210762#discussion_r1070636547
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -4,6 +4,7 @@
>  # platform that has NCG support
>  , useLLVM ? false
>  , withHoogle ? false
> +, installDocumentation ? true

Done.
