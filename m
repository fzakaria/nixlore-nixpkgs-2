From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Haskell: configuration-common: updates to overrides
Date: Tue, 23 Jun 2020 11:03:30 +0000
Message-ID: <91312.rc444141010@nixpkgs.nixlore.dev>
In-Reply-To: <91312.rc443902676@nixpkgs.nixlore.dev>
References: <91312@nixpkgs.nixlore.dev> <91312.rc443902676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91312#discussion_r444141010
X-GitHub-Login: Anton-Latukha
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

Done.

This thing also can be  semi-automated.
