From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.allure-pytest: init at 2.9.45
Date: Sun, 14 Nov 2021 22:20:43 +0000
Message-ID: <142396.c968374217@nixpkgs.nixlore.dev>
In-Reply-To: <142396@nixpkgs.nixlore.dev>
References: <142396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142396#issuecomment-968374217
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `allure-python-commons-test` and enabled the acceptance tests for `allure-pytest`.

Integration tests are being skipped. 
By skipping this test suite, we are excluding 14 passed and 3 failed tests, as far as I can tell.

This brings us to 188 passed, 6 skipped, and 6 xfailed tests for `allure-pytest` by only running the acceptance test suite.

`allure-python-commons` and `allure-python-commons-test` are now both running doctests, but will not print results unless tests fail.
I am not sure if this is ideal or if we always want to print test results, etc.

I have also added `pythonImportsCheck` to each package.
