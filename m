From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Mon, 10 Jul 2023 20:56:05 +0000
Message-ID: <242698.c1629719952@nixpkgs.nixlore.dev>
In-Reply-To: <242698@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#issuecomment-1629719952
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that trying to pass through `NIX_LDFLAGS` in the same way we were doing in the flake causes it to fail compiling a basic test program because the variable isn't expanded. I've gone removed `$NIX_LDFLAGS` from the end of the `NIX_LDFLAGS = ...` line.
