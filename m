From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape doesn't use NixOS Latex environment
Date: Fri, 29 Sep 2023 18:21:04 +0000
Message-ID: <246184.c1741313243@nixpkgs.nixlore.dev>
In-Reply-To: <246184@nixpkgs.nixlore.dev>
References: <246184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246184#issuecomment-1741313243
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also don't understand why the texmacs-wrapper adds texlive.combined.scheme-basic to PATH in the first place as texmacs has nothing to do with TeX or emacs and it appears to work just fine without it.

TeXmacs does use metafont, so I'm guessing that is the relationship.

But, as you mentioned, I don't see why texmacs would alter the user's global path.
