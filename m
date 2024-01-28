From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 28 Jan 2024 19:53:12 +0000
Message-ID: <259629.c1913703822@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#issuecomment-1913703822
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems very unpopular in the repository
> I […] favor […] [letting] someone else cleanup the unstable versions nixpkgs-wide

Disagree.

1. The change to our guidelines was made with no real announcements afew months ago (#234201) so many people likely didn't know that it was eventually made, but the details of its formatting have been discussed for a [long](https://github.com/NixOS/rfcs/pull/107) [time](https://github.com/NixOS/rfcs/pull/147). It's starting to be used in [recent](https://github.com/NixOS/nixpkgs/commit/613e86b7627e154b2ed844ba8a3a7345533aba46) [man-made](https://github.com/NixOS/nixpkgs/commit/4d2152d75f59ef1f10f112b0ee6528d3732929d6) [inits/bumps](https://github.com/NixOS/nixpkgs/commit/e55adab288be297b7653f71ab224b90313d03013).
2. Other documentation is simply outdated when it doesn't use the new guideline. (But I *will* update the example you pointed out, for consistency's sake :wink:)
3. "It's comparatively unpopular" also applies to the new `/pkgs/by-name` format - `1092` instances of `/pkgs/by-name/fo/foobar/package.nix` pattern, vs the entire rest of Nixpkgs.
4. "I'll just let someone else clean this up" just adds more work and points-of-conflict for whoever "wants" (read: feels most annoyed by non-compliant code) to fix the entirety of Nixpkgs.

I see none of these points as good reasons for not fixing this here & now, before it comes more annoying to properly address this post-merge.

If the only leftover issue is that you don't want this to go unmerged for an eternity: Since I'm currently using sigrok stuff for university work, I'll gladly stay on the ball w/r/t reviews and merge this - once I'm happy with its guideline compliance.
