From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PoC: darwin.apple_sdk_11_0.gcc12Stdenv: init
Date: Sat, 11 Feb 2023 14:26:01 +0000
Message-ID: <215059.c1426783973@nixpkgs.nixlore.dev>
In-Reply-To: <215059@nixpkgs.nixlore.dev>
References: <215059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215059#issuecomment-1426783973
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe worth filing upstream?

Also:
1. Maybe this should be its own PR, as technically the scope (e.g. branch name) has changed? (If the initial branch name was just focused on fixing the broken package, it wouldn't matter, but in this case...)
2. Either way, you should probably mention why we're adding the GCC stdenv in the commit message (and why it was broken until now in the unbreak one?)

Again, I'm probably being way too pedantic here. Sorry 😕
