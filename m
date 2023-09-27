From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix broken build due to cbfs tests for now
Date: Wed, 27 Sep 2023 12:46:58 +0000
Message-ID: <257635.r1646388926@nixpkgs.nixlore.dev>
In-Reply-To: <257635@nixpkgs.nixlore.dev>
References: <257635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257635#pullrequestreview-1646388926
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I was also thinking we should disable the test for now but haven't had time.

The test doesn't show a regression in diffoscope, just incompatibility with CBFS images produced by cbfstools 4.21, which also affects earlier (successfull) builds of diffoscope. (They just weren't being tested against cbfstools 4.21).

Reviewed-by: aij <aij@users.noreply.github.com>
