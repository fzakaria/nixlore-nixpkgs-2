From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: 3.2.2 -> 3.4.0
Date: Mon, 22 May 2023 07:33:28 +0000
Message-ID: <230737.c1556691169@nixpkgs.nixlore.dev>
In-Reply-To: <230737@nixpkgs.nixlore.dev>
References: <230737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230737#issuecomment-1556691169
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the [Spark versioning policy](https://spark.apache.org/versioning-policy.html):

>Feature release branches will, generally, be maintained with bug fix releases for a period of 18 months. For example, branch 2.3.x is no longer considered maintained as of September 2019, 18 months after the release of 2.3.0 in February 2018. No more 2.3.x releases should be expected after that point, even for bug fixes.
>
>The last minor release within a major a release will typically be maintained for longer as an “LTS” release. For example, 2.4.0 was released in November 2nd 2018 and had been maintained for 31 months until 2.4.8 was released on May 2021. 2.4.8 is the last release and no more 2.4.x releases should be expected even for bug fixes.

So this means that:
* Spark 2.4 should have been removed 2 years ago
* Spark 3.1 should have been removed in June 2022
* Spark 3.2 was first released in October 2021 so it is also out of the 18 months support window

Spark 3.3 was never added to nixpkgs.

> Also, why was this merged with zero reviews from maintainers?

None of the package maintainers that have been notified by the bot have provided feedback and it was also the case for the last security update we did in #194748. Are your information in `maintainers/maintainer-list.nix` correct?
