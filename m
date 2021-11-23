From: "GOKOP" <GOKOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] translate-shell: added missing (runtime) dependency on hexdump
Date: Tue, 23 Nov 2021 14:29:17 +0000
Message-ID: <146322.c976619078@nixpkgs.nixlore.dev>
In-Reply-To: <146322@nixpkgs.nixlore.dev>
References: <146322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146322#issuecomment-976619078
X-GitHub-Login: GOKOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build it and run in nix-shell simple `trans -s en -t pl "hello world" ` (I don't have access to a computer right now so options might be wrong in that example) fails with "hexdump: command not found". And indeed, the actual script calls hexdump.

I'm building it from the nixpkgs channel cause I'm not on NixOS, if that matters
