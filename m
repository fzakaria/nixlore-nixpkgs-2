From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Tue, 22 Nov 2022 16:08:31 +0000
Message-ID: <201798.rc1029538662@nixpkgs.nixlore.dev>
In-Reply-To: <201798.rc1027231600@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.rc1027231600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1029538662
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      ln -s ${decorator} decorator-5.0.9-py3-none-any.whl
> +      ln -s ${pickleshare} pickleshare-0.7.5-py2.py3-none-any.whl
> +      ln -s ${Pygments} Pygments-2.9.0-py3-none-any.whl
> +      ln -s ${traitlets} traitlets-4.3.3-py2.py3-none-any.whl
> +      ln -s ${six} six-1.16.0-py2.py3-none-any.whl
> +      ln -s ${ipython_genutils} ipython_genutils-0.2.0-py2.py3-none-any.whl
> +      ln -s ${ipdb} ipdb-0.13.9.tar.gz
> +      ln -s ${Cython} Cython-0.29.26.tar.gz )

> I suspect

Your suspicions are wrong.

> Perhaps, just perhaps, building in the most ideal way isn't the priority for fb team right now?

Where did someone say it should *be* their priority? I'm getting pretty tired of people who aren't maintainers, or do not contribute actively to maintaining nixpkgs, constantly shoving words in the mouths of developers, all because they're in a rush to complain we aren't doing free work for them *fast enough*. Sapling was released *a week ago*. We're lucky someone even stepped up to try this early given my initial glance at the complexity of the package. And you still complaining that we still haven't merged this fast enough, still?

The Sapling team is not obligated to make changes we need; in fact if they said "No" to everything we wanted here, *that would still be informative for our purposes so we know what to expect*. This is good! This is literally completely self-evident to anyone who has had to work between teams before! Literally this happens *all the time* in open source. These are relevant things to maintainers who are responsible for delivering the software to Nix users.

Again: The current expression works. It basically *looks fine*, too, assuming we're on board with all this. I never said I wasn't. I think we *should* have communication with them to make it easy as possible to maintain this in the future, especially wrt concerns like `Cargo.lock`. In my experience communicating with upstreams, I think this will in turn give the Sapling developers a little insight into what we and others will need. None of this is in conflict.

> I know I sound very bitter but I see this attitude repeatedly where PR creators are punished for their attempts.

Let me get this straight: you aren't writing the patches, you aren't maintaining the package, you aren't writing the software. The only thing you seem to be doing is posting in a text box about how we aren't doing this to your personal liking and at the speed which personally makes you happy &mdash; yet *you're* the one who is bitter and whose feelings need to be assuaged? Sorry, but that sounds like a "You" problem entirely.
