From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Remove openssl_1_1 from fhsenv
Date: Sat, 13 May 2023 19:51:53 +0000
Message-ID: <231533.r1425455610@nixpkgs.nixlore.dev>
In-Reply-To: <231533@nixpkgs.nixlore.dev>
References: <231533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231533#pullrequestreview-1425455610
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @mweinelt! We probably don't even need game specific libraries like this added to the default fhsenv anymore (since pressure-vessel was introduced).

At first I was confused why protontricks was one of the packages affected by the removal, but realized it was just a transitive problem from `steam-run`. I'm guessing there's also some other packages listed in #210452 that'll be fixed by this too.

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
