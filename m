From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scrapy: disable flaky test
Date: Sun, 23 May 2021 16:55:47 +0000
Message-ID: <124153.c846593270@nixpkgs.nixlore.dev>
In-Reply-To: <124153@nixpkgs.nixlore.dev>
References: <124153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124153#issuecomment-846593270
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seem slike a dependency needs to be fixed first:

```
builder for '/nix/store/n14g214sddszkp4a5pzdhc5nhsp8wqwi-python3.8-parsel-1.6.0.drv' failed with exit code 1; last 10 log lines:
  FAILED tests/test_selector.py::SelectorTestCase::test_replacement_null_char_from_body
```
