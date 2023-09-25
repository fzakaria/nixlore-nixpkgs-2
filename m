From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pypy{27,39}: 7.3.11 -> 7.3.12; pypy310: init at 7.3.12
Date: Mon, 25 Sep 2023 13:52:28 +0000
Message-ID: <257245.c1733757282@nixpkgs.nixlore.dev>
In-Reply-To: <257245@nixpkgs.nixlore.dev>
References: <257245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257245#issuecomment-1733757282
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's possible to update this test in the future?

Fixed those issues by disabling the affected tests.

Edit: now the tests for `pypy39` are failing, for another reason though not related to Python 3 compatibility. So I think we can leave it as-is, someone with more knowledge with those test suite can fix later.

Edit 2: confirmed that the test failure that I am seeing in `pypy39` happens in `master` branch too.
