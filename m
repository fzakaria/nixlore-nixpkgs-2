From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Wed, 19 May 2021 16:27:15 +0000
Message-ID: <121493.c844266582@nixpkgs.nixlore.dev>
In-Reply-To: <121493@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493#issuecomment-844266582
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that it can be frustrating if a drive-by contribution drags on for too long

i'm more annoyed at seeing the maintainer merge another (newer) PR for this package but not even comment on this one

> I do not want to compromise on review standards.

please don't

> Would you consider staying on the old version and using fetchpatch instead?

i did bring that up as an option, i was just a bit hesitant because 603 other commits sounds like a lot of opportunity for that patch to have unintended consequences, but it seems simple enough
i don't think this is up to me to decide, but i wasn't going to do so without at least mentioning how far behind the rc1 is

> I'm not sure about the reformatting commit

i found it necessary to reformat at least the `nativeBuildInputs` part (the additions to which i made purely to suppress some configuration "not found" warnings),
at which point i preferred to use a tool to do so

(bikeshedding side note: i like having some freedom in package formatting,
like having a few short inputs on the same line,
or having a closing `;` on a separate line in a package that gets refactored often
or having parenthesis around a single logical statement in an `if` if there's a chance i'd want to change the content
and think at least `nixpkgs-fmt` would be too strict in that regard)
