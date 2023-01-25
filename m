From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Wed, 25 Jan 2023 20:16:45 +0000
Message-ID: <211615.c1404174505@nixpkgs.nixlore.dev>
In-Reply-To: <211615@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#issuecomment-1404174505
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckiee 
> it'd be nice if someone could test the existing packages you've updated to make sure they still work.

Only `pappl` was updated which is a framework, but without any users inside nixpkgs (prior to this PR) AFAIK.

> have you tested all this on a recent nixpkgs?

I've rebased the PR to master a few days ago.
The binaries themselves seem to work, however I couldn't really test the printer applications themselves as I don't have compatible hardware for all of them (e.g. I don't have an lprint-compatible label printer at the moment).
