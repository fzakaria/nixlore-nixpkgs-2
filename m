From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Haskell: configuration-common: updates to overrides
Date: Tue, 23 Jun 2020 10:08:19 +0000
Message-ID: <91312.rc444112511@nixpkgs.nixlore.dev>
In-Reply-To: <91312.rc443902676@nixpkgs.nixlore.dev>
References: <91312@nixpkgs.nixlore.dev> <91312.rc443902676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91312#discussion_r444112511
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

Ok.

I thought about it, obviously.

I refuted it with that it is a responsibility of maintainers to make the release to fix builds, it is not our responsibility to push them to make releases.
Of course, we can foster them, and it would give us the link to check with the same util.

I thought of it just to basically have a CLI util that returns last Hackage version.

Also, I straightly adopted a practice to cycle through open reports "New/Next release". Made a release - close its report, and open new report for the next release, have those regularly named reports - that seems logical both from an organizational and downstream community perspective.

I would open upstream report requests regarding those entries, but again, it is really the main upstream maintainers responsibility to give a release to give the community the working project builds.
