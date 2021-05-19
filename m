From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 19 May 2021 02:14:30 +0000
Message-ID: <122687.c843691577@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-843691577
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might just close this PR, the rebase broke it pretty thoroughly as did my attempt to follow this suggestion: https://github.com/NixOS/nixpkgs/pull/122687#discussion_r634263657

I cannot reproduce the error (https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-843324410) in a nix-shell, and the nix-build takes around 10 minutes to run before even starting the tests, so it's tricky to debug.
