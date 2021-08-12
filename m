From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.2.8
Date: Thu, 12 Aug 2021 01:17:56 +0000
Message-ID: <132174.c897272419@nixpkgs.nixlore.dev>
In-Reply-To: <132174@nixpkgs.nixlore.dev>
References: <132174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132174#issuecomment-897272419
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found out why this package required lark-parser 0.8.0... just pushed a version that overrides the version of lark-parser used, and made sure to test the binaries on actual `.gd` files.. I should really test my own PRs a lot more thoroughly.
Please review this version.
