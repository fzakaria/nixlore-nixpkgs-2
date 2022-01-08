From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sat, 08 Jan 2022 23:05:27 +0000
Message-ID: <153147.c1008174199@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1008174199
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ack, sorry, I think I confused myself by habitually referring to the stable docs. I see now that the current derivation generates a bunch of Caddyfile syntax, and allows the user to _append_ to that with `extraConfig`. So it's not terribly feasible to just accept JSON there too.

I think your change looks good then, although the documentation of what happens in the `configFile` vs. generated config scenarios could be a bit clearer. I can take a stab at that now.
