From: "jgarte" <jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-im: 0.8.1 -> 0.8.2
Date: Sat, 14 Aug 2021 07:09:06 +0000
Message-ID: <122895.c898849671@nixpkgs.nixlore.dev>
In-Reply-To: <122895@nixpkgs.nixlore.dev>
References: <122895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122895#issuecomment-898849671
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 

wdyt of enabling tests on this package, now that they exist?

I'm trying to figure out how to run the test suite.

It requires valgrind as an additional dependency.

https://github.com/andmarti1424/sc-im/tree/main/tests

The author is vendoring [assert.sh](https://github.com/lehmannro/assert.sh
) for the test suite: 

https://github.com/andmarti1424/sc-im/blob/main/tests/assert.sh


Maybe assert.sh is something else that we need to package in order to enable the tests since it is not in nixpkgs...
