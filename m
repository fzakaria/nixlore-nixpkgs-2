From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Wed, 04 Feb 2026 10:06:59 +0000
Message-ID: <205690.c3846495522@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3846495522
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I only had to cheat a little bit (disabling some tests that use `xvfb-run` - not sure if that's the actual reason or a red herring - and changing away from the `breeze` theme because `kwallet` has a dependency loop that I don't understand), but I can now build my desktop system configuration with [my branch](https://github.com/SFrijters/nixpkgs/commits/structuredattrs-prs-stacked-staging-2026-02-01). It's only anecdotal but it was a nice goal for me to work towards :) I still need to clean up the branch and make a bunch of PRs, mostly for `passAsFile`-related stuff; they should arrive over the next few days or so.
