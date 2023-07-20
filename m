From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.3p1 -> 9.3p2
Date: Thu, 20 Jul 2023 20:08:49 +0000
Message-ID: <244402.c1644532633@nixpkgs.nixlore.dev>
In-Reply-To: <244402@nixpkgs.nixlore.dev>
References: <244402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244402#issuecomment-1644532633
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how badly _does_ this issue impact NixOS? it's my understanding that the presence of certain libraries in /usr/lib is required for the exploit to work, and /usr/lib doesn't exist on NixOS (and I don't see any obvious patch in nixpkgs that would alter the location ssh-agent is happy to load libraries from).

still, people do use nix and nixpkgs on non-NixOS systems.
