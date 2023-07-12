From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: fix darwin build
Date: Wed, 12 Jul 2023 09:55:37 +0000
Message-ID: <242966.c1632206230@nixpkgs.nixlore.dev>
In-Reply-To: <242966@nixpkgs.nixlore.dev>
References: <242966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242966#issuecomment-1632206230
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it's still failing. I'm not very familiar with packaging for darwin.
I found `libiconv` & `Security` were used in the upstream flake.nix:
https://github.com/tweag/nickel/blob/1.1.1-release/flake.nix#L101-L102
But I can't anything else that would be missing.
