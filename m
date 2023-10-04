From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Wed, 04 Oct 2023 15:38:55 +0000
Message-ID: <258972.r1657945252@nixpkgs.nixlore.dev>
In-Reply-To: <258972@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#pullrequestreview-1657945252
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With 70cf1cfeb4ce9449dcb3e8d479bab5262d4956b4 (the version before the rename) I did run some builds (`nixosTests.nscd` and `nixosTests.avahi`), which should give some exposure into nss lookups still working.

`coreutils`, `libpng-apng-1.6.40` and `gnutls` were a bit flaky, but ultimately the builds succeeded!

I tried to reproduce the same `2.38-master.patch.gz` as @edef1c, but for some reason mine does have a slightly different format (Author and Date, instead of Author[Date] and Commit[Date] fields), but the patch contents are the same.

I'd say let's get this in, we can have a discussion around the patch workflow later.

Reviewed-by: flokli <flokli@users.noreply.github.com>
