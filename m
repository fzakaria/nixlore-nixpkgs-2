From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python,pythonPackages: make aliases
Date: Wed, 12 Jan 2022 19:42:22 +0000
Message-ID: <154687.c1011390823@nixpkgs.nixlore.dev>
In-Reply-To: <154687@nixpkgs.nixlore.dev>
References: <154687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154687#issuecomment-1011390823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just to make sure i understand, this is just changing `python` to `python2` in situations where python2 was being passed in as an argument at top level?

No, only where neither `python2` nor `python3` were used explicitly. If there is something like `override { python = python2; }` in `all-packages.nix` then this PR doesn't touch that package.
