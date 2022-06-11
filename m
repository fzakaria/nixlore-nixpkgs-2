From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Typecheck TestScript
Date: Sat, 11 Jun 2022 11:56:44 +0000
Message-ID: <171280.c1152910832@nixpkgs.nixlore.dev>
In-Reply-To: <171280@nixpkgs.nixlore.dev>
References: <171280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171280#issuecomment-1152910832
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok this looks good to me. I can imagine that as soon as we merge this, some people will jump at me for breaking their tests.

Checking in. This single-handedly broke ~ 40 tests because of stuff like `wait_for_open_port("80")`.
This is pretty trivial to fix and could have been done in this PR...
