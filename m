From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/writeTextFile: fix for names with spaces
Date: Wed, 02 Mar 2022 23:46:15 +0000
Message-ID: <162246.c1057514140@nixpkgs.nixlore.dev>
In-Reply-To: <162246@nixpkgs.nixlore.dev>
References: <162246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162246#issuecomment-1057514140
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd swear @dasJ fixed this a couple of months ago. Must have been a different function.

Could you add a test?

Have a look at `pkgs/test/default.nix`. That one contains `[nixpkgs]$ nix-build -A tests.trivial-builders` for example.
