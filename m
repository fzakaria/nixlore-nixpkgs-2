From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 07 Sep 2021 17:40:02 +0000
Message-ID: <120761.rc703708594@nixpkgs.nixlore.dev>
In-Reply-To: <120761.rc621104180@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.rc621104180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r703708594
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +, lastfmSupport ? false
> +, lyricsManiaSupport ? false
> +, lyricsWikiSupport ? false
> +, multimediaKeySupport ? false
> +, musicBrainzSupport ? false
> +, podcastSupport ? false
> +, streamripperSupport ? false
> +, wikipediaSupport ? false

> > In the current setup there is not even a test that exile's build system accepts the libraries that we may pass to it.
> 
> Is there a simple way to test packages with different combinations of inputs? I'm not familiar, though a hack would be to add another top level package `exaileWithPlugins` in which all the flags are true.

Such package is often called `exaileFull` (e.g. `gitFull`).

> > > Also isn't your argument equally valid against any number of options?
> 
> > Not sure what you mean by that.
> 
> I'm working from the assumption that options are not generally tested and if that's the case then it's not clear that many options are worse in principle than fewer options.

More options means more combinations to test/debug, or, if you like, combinations left untested.
