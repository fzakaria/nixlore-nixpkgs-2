From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fft: unmark broken
Date: Thu, 08 Jun 2023 01:26:38 +0000
Message-ID: <233884.c1581752180@nixpkgs.nixlore.dev>
In-Reply-To: <233884@nixpkgs.nixlore.dev>
References: <233884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233884#issuecomment-1581752180
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for reporting this.

I went ahead and marked it unbroken and disabled the test suite in fc8620b7cf4 in https://github.com/NixOS/nixpkgs/pull/236431.

My guess is that the tests have recently started failing because of https://github.com/nick8325/quickcheck/issues/359, but it is just a problem in the `fft` test suite.  However, I wasn't able to find an issue tracker for `fft`, so I couldn't even find anywhere to report it :-|
