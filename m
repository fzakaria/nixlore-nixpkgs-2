From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add ark as a file archiver
Date: Mon, 13 Feb 2023 04:35:24 +0000
Message-ID: <209821.c1427330915@nixpkgs.nixlore.dev>
In-Reply-To: <209821@nixpkgs.nixlore.dev>
References: <209821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209821#issuecomment-1427330915
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we are aiming to have a desktop environment that does most things that most people will need out of the box, then I'm all for including ark as part of the default set.

Sure, some people don't like it, but being on the "path of least surprise" should trump one person's personal preference.

We essentially have these options:

1. leave it out and have people add it manually. This could be handled by having a wiki page or similar that describes "things you probably want to add in after enabling KDE".
2. add it in by default. Some will not use it and others will actively dislike it. And so what? We are not trying to optimize for the smallest possible installation size when talking desktops. Those who don't like it can simply not use it.
3. add it to the optional packages list which means people who really want to can simply remove it through the "excludedPackages" option.
   
   
I'm very much in favour of option 3 though. It will do what most people expect and still allow those die-hards to exclude it.
