From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorly: 0.8.0 -> 0.8.1 re-enabled tests, unmark broken on aarch64-linux
Date: Sat, 24 Jun 2023 21:56:08 +0000
Message-ID: <239514.c1605749325@nixpkgs.nixlore.dev>
In-Reply-To: <239514@nixpkgs.nixlore.dev>
References: <239514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239514#issuecomment-1605749325
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `test_svd_time` still fails on my laptop, and is probably appropriate to disable because the timing on Hydra etc won't be repeatable.

thank you for testing this,

I've re-disabled that test and added comment for future me :-)
