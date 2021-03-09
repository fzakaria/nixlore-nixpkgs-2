From: "teehemkay" <teehemkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugins.fzf-fish: init at 5.6
Date: Tue, 09 Mar 2021 14:43:45 +0000
Message-ID: <115519.c793988578@nixpkgs.nixlore.dev>
In-Reply-To: <115519@nixpkgs.nixlore.dev>
References: <115519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115519#issuecomment-793988578
X-GitHub-Login: teehemkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Thank you for your review; I amended your suggestions.
> 
> CC: @teehemkay (I saw that you were trying to package this plugin as well)

I was indeed, but didn't managed to do it successfully.

I was having this weird issue where the loop that executes the scripts in `conf.d` in `wrapper.nix` was failing silently thus breaking the plugins...
But if I ran the script manually it worked...

This was with a test environment setup using `nix-shell` and `wrapFish` and I was packaging the missing plugins using `niv`.

Had to give up looking into it due to lack of time (and understanding ;-)
But will circle back to it at a later time (maybe this week-end). There's a couple of other plugins I'd like to package as well (`z`, `autopair` and `tide`)

Also waiting for `fish` 3.2 to land in `unstable`

Meanwhile this looks fine to me. Thank you for packaging those!

Thanks
