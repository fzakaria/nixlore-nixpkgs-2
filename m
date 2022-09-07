From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: stdenv.mkDerivation: topologically sorted phases
Date: Wed, 07 Sep 2022 15:51:56 +0000
Message-ID: <189714.c1239577456@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714#issuecomment-1239577456
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could see a hook as a one-off phase with a _before_ and _after_ to put it in the correct place. We might even treat the existing hooks that way with some adapter code. You can then order hooks with the same functions that order phases.
