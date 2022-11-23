From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 23 Nov 2022 23:00:20 +0000
Message-ID: <201951.c1325748016@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1325748016
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, `noto-fonts-basic` or maybe `noto-fonts-common`.

I like `noto-fonts-common` and will edit this PR.

> But messing with fontconfig doesn't create a font with an absurd number of symbols. Rather, it creates a lot of fonts with the same name and different version numbers ([FONTVERSION](https://lists.freedesktop.org/archives/fontconfig/2022-January/006860.html) allows specifying the sort order of identical fonts). Most programs only display one entry for all these seemingly-identical fonts, and the font fallback works properly to display all the characters.

I apologize if my following statement is uninformed since i don't really know much about (lib)fontconfig, but this sounds cursed and not like something that should be shipped to any users except those who explicitely ask for it.

> > Inkscape
> 
> Well, there is an [open Inkscape bug](https://gitlab.com/inkscape/inbox/-/issues/7797) to make font choosing with Noto easier.

I know, said friend of mine has opened this bug.

Overall, your comment mentions lots of interessting facts and approaches, but I can't conclude from it what's your opinion on this PR. I think that this PR is currently the easiest way of making font selection less annoying for every plasma user. I think that it should be merged (but I'm obviously biased on this, since I *opened* this PR) as is (except for the name change discussed above), and then reducing the clutter for the main package (i.e. by merging the fonts as you suggested), should be part of a seperate effort. But maybe that „effort“ is also waiting for google to provide a solution, which would have the advantage of uniformity, however looking at the age of the comments, I doubt this will happen anytime soon.

Could you agree with this strategy or do you think this PR should be drastically changed to implement one of the approaches you mentioned?
