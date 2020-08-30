From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: allow loading external extensions
Date: Sun, 30 Aug 2020 10:39:11 +0000
Message-ID: <95114.c683404267@nixpkgs.nixlore.dev>
In-Reply-To: <95114@nixpkgs.nixlore.dev>
References: <95114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95114#issuecomment-683404267
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could run inkscape with hexmap and it works.

:+1: 

> The inkscape-with-extensions attrset probably needs recurseIntoAttrs for discoverability.

Nice, I didn't know about that! Tested with `nix search -u hexmap` and indeed adding `recurseIntoAttrs` makes it show up. Updated the PR.
