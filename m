From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Wed, 04 Jan 2023 19:51:08 +0000
Message-ID: <208793.c1371351511@nixpkgs.nixlore.dev>
In-Reply-To: <208793@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#issuecomment-1371351511
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can run the tests by `nix-build -A androidenv.tests` command and it fails as expected after [6a1993e](https://github.com/NixOS/nixpkgs/pull/208793/commits/6a1993e7152bd97d48e65b3c7029b28905ce6f2a), but it's not failing here and when running `nix-build -A phoronix-test-suite.tests`! Investigating more!
