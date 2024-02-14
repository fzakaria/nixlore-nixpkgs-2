From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberfa: 2.0.0 -> 2.0.1
Date: Wed, 14 Feb 2024 10:43:36 +0000
Message-ID: <260937.c1943500107@nixpkgs.nixlore.dev>
In-Reply-To: <260937@nixpkgs.nixlore.dev>
References: <260937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260937#issuecomment-1943500107
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Would it be possible to mark it as ready and get it merged? Maybe the reason to mark this PR as draft is no longer valid. Backporting this patch release would also be welcome.

liberfa 2.0.1 includes useful numerical fixes (from the SOFA release), which reduce floating point rounding error. From the [readme](https://github.com/liberfa/erfa/blob/v2.0.1/README.rst):

> ERFA 2.0.1 and SOFA "20231011"
> * Only small bug fixes in the SOFA release. The only differences between ERFA 2.0.1 and SOFA "20231011" remain the added eraVersion, eraSofaVersion, and leap second functions noted above.

[Changes](http://www.iausofa.org/2023_1011_C/sofa/changes.lis) in the SOFA release:
> STARPV, PVSTAR Code changes to make better use of machine precision
