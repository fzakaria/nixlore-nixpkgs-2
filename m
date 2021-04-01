From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: check that `url` is a string
Date: Thu, 01 Apr 2021 22:23:14 +0000
Message-ID: <118283.c812205816@nixpkgs.nixlore.dev>
In-Reply-To: <118283@nixpkgs.nixlore.dev>
References: <118283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118283#issuecomment-812205816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know a way, but [before this](https://hydra.nixos.org/build/140479925) the error I got was completely without a trace, so I had to bisect. Nested lists (cause `urls = [url]`) often work, but the `tarballs` job fails on them... except it apparently doesn't comb through `patches` or some similar reason why we haven't hit the other commit in this PR until now that I add the type-check.

I was just asking incase it would be easy but lets unblock the channel now!

---

@sternenseemann maybe we can clean this up in another PR? The existing check is also that complicated and this is just the check the other way around.
