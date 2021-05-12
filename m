From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable flaky tests
Date: Wed, 12 May 2021 20:38:21 +0000
Message-ID: <122716.c840081033@nixpkgs.nixlore.dev>
In-Reply-To: <122716@nixpkgs.nixlore.dev>
References: <122716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122716#issuecomment-840081033
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear this may be the tip of the iceberg with sanic's flaky tests. At least on a slightly loaded macos 10.15 system, I'm commonly getting test failures, particularly in `test_timeout_logic.py`.
