From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal: enable tests
Date: Wed, 06 Apr 2022 01:22:57 +0000
Message-ID: <167455.c1089620750@nixpkgs.nixlore.dev>
In-Reply-To: <167455@nixpkgs.nixlore.dev>
References: <167455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167455#issuecomment-1089620750
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think if it takes that much to get the tests to pass it is better to keep them disabled.

Integration tests and databases are disabled. But A LOT of tests are running. It is not skipping that much as you might think. The package is large. And very well tested which leads to lots of tests. So more skipping tests in this case. Unless I had to provide databases and do integration.
