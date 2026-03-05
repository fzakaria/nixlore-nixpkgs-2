From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Thu, 05 Mar 2026 10:19:38 +0000
Message-ID: <205690.c4003981646@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4003981646
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some PRs still have to be merged or make their way through staging, but wild environment variables living outside of `env` have been (mostly) eliminated from top level packages, the Perl package set and the Python package set. It would be nice to add some documentation (but I don't know what the best place for that would be) and/or add some sort of ratchet to prevent the trickle of new instances that is happening (but I have no idea at all how to go about that).

Special thanks to @gepbird and @jopejoe1 for helping merge a lot of this round of PRs.

Next step for me is finally tackling some of the load-bearing instances of `passAsFile`.

I'm still testing with my desktop system configuration (on a [new branch](https://github.com/SFrijters/nixpkgs/commits/structuredattrs-prs-stacked-staging-2026-03-02)) and almost of the commits needed on top of staging are existing PRs, or `passAsFile`-related.
