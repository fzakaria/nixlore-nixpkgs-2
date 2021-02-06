From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: init at 2.4.0
Date: Sat, 06 Feb 2021 21:27:36 +0000
Message-ID: <112167.c774546519@nixpkgs.nixlore.dev>
In-Reply-To: <112167@nixpkgs.nixlore.dev>
References: <112167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112167#issuecomment-774546519
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112167` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ticker
```bash
  [Panic!] Quote GetQuotes Response [It] should have expected fields in the response 
  github.com/achannarasappa/ticker/internal/quote_test/quote_contract_test.go:72
  
  Ran 5 of 5 Specs in 0.002 seconds
  FAIL! -- 4 Passed | 1 Failed | 0 Pending | 0 Skipped
  --- FAIL: TestQuote (0.00s)
  FAIL
  FAIL      github.com/achannarasappa/ticker/internal/quote 0.008s
  FAIL
cannot build derivation '/nix/store/wj8ks4xxj9672ik41yvwfbs7hjlac5g3-env.drv': 1 dependencies couldn't be built
```
