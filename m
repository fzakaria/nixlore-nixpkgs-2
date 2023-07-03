From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Mon, 03 Jul 2023 22:27:44 +0000
Message-ID: <237651.c1619216086@nixpkgs.nixlore.dev>
In-Reply-To: <237651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#issuecomment-1619216086
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for the feedback and suggestions! :)
I've implemented most everything, but I do have one point of confusion; since we're now using `buildMavenPackage` to build the derivation, we can't use the `finalAttrs` pattern (as with `stdenv.mkDerivaiton`). I've reverted to using `rec` but I'm wondering if perhaps there's a better way?

> I made some comments.
> 
> Don't forget that your PR should only contains 2 commits in the end:
>     1. One commit for adding the new maintainer (you)
>     2. One commit for the new derivation.

Sgtm. I figure I'll just squash them when I get the go-ahead :)
