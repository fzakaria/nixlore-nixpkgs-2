From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.vivid: Mark unbroken & disable tests
Date: Thu, 11 Feb 2021 13:36:17 +0000
Message-ID: <112761.rc574504875@nixpkgs.nixlore.dev>
In-Reply-To: <112761.rc574465788@nixpkgs.nixlore.dev>
References: <112761@nixpkgs.nixlore.dev> <112761.rc574465788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112761#discussion_r574504875
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1572,4 +1572,7 @@ self: super: {
>    # This is fixed on lens master. Remove this override on assert fail.
>    lens = assert super.lens.version == "4.19.2"; doJailbreak (dontCheck super.lens);
>  
> +  # Test suite fails, upstream not reachable for simple fix (not responsive on github)

Ah, I've been a bit terse on that. It's not that they didn't respond, instead they say [in the readme](https://github.com/vivid-synth/vivid#vivid---music-and-sound-synthesis-in-haskell) that they do not respond to PRs in general on github.

Development seems to be non-public, supposedly coordinated via a mailing list that has been inactive since months: https://we.lurk.org/hyperkitty/list/haskell-art@we.lurk.org/
I'm currently trying to get in there and find out more details.

Nevertheless, everything compiles and seems to work. Do you want to wait for more details about upstream responsivity?
