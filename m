From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.pandoc: fix build on i686-linux
Date: Mon, 14 Aug 2023 20:42:10 +0000
Message-ID: <249170.c1678030466@nixpkgs.nixlore.dev>
In-Reply-To: <249170@nixpkgs.nixlore.dev>
References: <249170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249170#issuecomment-1678030466
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling pandoc's tests is not unheard of since they are a bit version sensitive, but I'd like to know what's going on here before I accept platform specific test failures. Sadly pandoc's test suite is bit of a pain to debug.
