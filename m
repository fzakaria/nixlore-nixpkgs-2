From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.word2vec: fix build
Date: Thu, 17 Sep 2020 21:26:11 +0000
Message-ID: <98143.c694508476@nixpkgs.nixlore.dev>
In-Reply-To: <98143@nixpkgs.nixlore.dev>
References: <98143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98143#issuecomment-694508476
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package helpfully has `gcc` hardcoded into its build system, so to get this working (again?) on macos, you'll need to provide `pkgs.gcc` in the `nativeBuildInputs`. That having been said, when I do so, I still get 3 test failures on macos 10.14.
