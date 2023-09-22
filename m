From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.05] bind: 9.18.16 -> 9.18.19
Date: Fri, 22 Sep 2023 00:44:29 +0000
Message-ID: <256469.c1730546625@nixpkgs.nixlore.dev>
In-Reply-To: <256469@nixpkgs.nixlore.dev>
References: <256469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256469#issuecomment-1730546625
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could perhaps do with https://github.com/NixOS/nixpkgs/commit/5842d103dc043697692265ecc65572b590e3ab37 to allow it to continue building on i686.

Other than that, `nixpkgs-review` reveals no new failures, macos 10.15 & nixos x86_64. `passthru.tests` pass. `pkgsCross.aarch64-multiplatform` variant builds.
