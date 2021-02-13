From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Sat, 13 Feb 2021 21:54:48 +0000
Message-ID: <112823.c778683438@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-778683438
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deviant thanks for that. I guess this should have been obvious to me, but honestly I'm sure I would have been confused the first time I rebooted that machine and had some permissions issues :laughing: Fortunately many services use `StateDirectory` which would save the day for a number of systems.

A big :+1: on this PR from me.
