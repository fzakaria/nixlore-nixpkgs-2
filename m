From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Sun, 08 Nov 2020 12:37:50 +0000
Message-ID: <102766.c723571842@nixpkgs.nixlore.dev>
In-Reply-To: <102766@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#issuecomment-723571842
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add the new arch to `lib/tests/systems.nix`. I suggest having a look at the file's log, because this issue happened more often when new architectures were added.
