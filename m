From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket 8.0: `raco test` broken
Date: Thu, 01 Sep 2022 23:25:14 +0000
Message-ID: <116086.c1234899377@nixpkgs.nixlore.dev>
In-Reply-To: <116086@nixpkgs.nixlore.dev>
References: <116086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116086#issuecomment-1234899377
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce with instructions, closing, reopen if it is indeed still broken.

```
/tmp via ❄️  impure (shell) 
❯ raco test temp.rkt temp2.rkt
raco test: "temp.rkt"
--------------------
FAILURE
name:       check-equal?
location:   temp.rkt:5:0
actual:     0
expected:   42
--------------------
raco test: "temp2.rkt"
--------------------
FAILURE
name:       check-equal?
location:   temp2.rkt:5:0
actual:     0
expected:   42
--------------------
2/2 test failures
```
