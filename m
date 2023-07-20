From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: unvendor llhttp
Date: Thu, 20 Jul 2023 18:39:02 +0000
Message-ID: <244541.c1644414208@nixpkgs.nixlore.dev>
In-Reply-To: <244541@nixpkgs.nixlore.dev>
References: <244541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244541#issuecomment-1644414208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Without downloading from GitHub and re-cythonizing everything, the test suite doesn't fail. However the path `vendor/llhttp` is hardcoded in the cythonized `aiohttp/_cparser.c`, so `rm -r vendor` leads to an error.~
The error in the testsuite was simply related to 1970 timestamps.
