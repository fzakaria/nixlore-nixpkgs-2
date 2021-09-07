From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 07 Sep 2021 10:32:03 +0000
Message-ID: <120761.rc703389035@nixpkgs.nixlore.dev>
In-Reply-To: <120761.rc621104180@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.rc621104180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r703389035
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

> I guess I don't really accept the premise that it's a package manager's job to test whether the optional dependencies -- as declared by upstream -- are truly optional.

When you write an API with a bunch of knobs you usually want those to be tested. In the current setup there is not even a test that exile's build system accepts the libraries that we may pass to it. It will be up to a user to discover if something is broken.

> Also isn't your argument equally valid against any number of options?

Not sure what you mean by that.
