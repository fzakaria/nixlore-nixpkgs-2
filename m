From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Sun, 09 Oct 2022 10:09:21 +0000
Message-ID: <194207.c1272506549@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1272506549
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree raw is a bit excessive, but I'd rather have something unsupported than something that's subtly broken by default. We can't just assume that any attrset can be merged, because we have no idea what it is supposed to mean.

So, your suggestion is to just use `raw` to have some **basic** merging capabilities (e.g. for `allowUnfree` and freeform options that are not an attr-set)?

> We should have a type for overlays

Is that related to this change? Overlays are IIRC not passed into `config`, but directly to `<nixpkgs>`.
