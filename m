From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 2021-01-13 -> 0.1.10
Date: Sat, 26 Mar 2022 22:38:43 +0000
Message-ID: <165885.c1079787834@nixpkgs.nixlore.dev>
In-Reply-To: <165885@nixpkgs.nixlore.dev>
References: <165885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165885#issuecomment-1079787834
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But maybe it's time to ship gotools_1_17, gotools_1_18 and so forth, so that these tools stay more in lockstep with the toolchain? I haven't done this here, because there's no breaking changes, so using bleeding edge gotools should still work fine for users of older Go versions, but I thought I'd bring it up in case that's something we want to do in future.

I doubt I'd be in favour of this even with breaking changes. We should just package the latest version and if people want a older one the can use a pinned `nixpkgs` revision.

> Alternatively, I can make myself the maintainer, if you want to treat this as separate from the mainline toolchain.

Yes, I'd prefer to keep this separate.
