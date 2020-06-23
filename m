From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Haskell: configuration-common: updates to overrides
Date: Tue, 23 Jun 2020 00:56:40 +0000
Message-ID: <91312.rc443902676@nixpkgs.nixlore.dev>
In-Reply-To: <91312.patch.ed96ed88acf3@nixpkgs.nixlore.dev>
References: <91312@nixpkgs.nixlore.dev> <91312.patch.ed96ed88acf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91312#discussion_r443902676
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1120,8 +1116,8 @@ self: super: {
>    # });
>    libnix = dontCheck super.libnix;
>  
> -  # Jailbreak: https://github.com/jaor/xmobar/issues/463
> -  # The test suite tries to mess with ALSA, which doesn't work in the build sandbox.
> +  # > 0.33 => rm 464.patch

In addition to a message like `> 0.33 => rm 464.patch`, would you be able to open a PR upstream asking for a new release?  (Or at least a Hackage revision...)  And then link to that issue here?

It is nice to have an upstream issue where we can potentially communicate with the upstream maintainer about releases.

(The same goes for `nix-fmt` and possibly `rib` below.)
