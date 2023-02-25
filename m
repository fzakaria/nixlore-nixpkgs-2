From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns, pdns-recursor: find config in /etc by default
Date: Sat, 25 Feb 2023 20:21:42 +0000
Message-ID: <218280.r1314564465@nixpkgs.nixlore.dev>
In-Reply-To: <218280@nixpkgs.nixlore.dev>
References: <218280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218280#pullrequestreview-1314564465
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested with `nixosTests.{pdns-recursor,powerdns,ncdns}` and the passed.
There's a failing test, `nixosTests.powerdns-admin` but it was already broken.
Looks good to me.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
