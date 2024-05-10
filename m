From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Fri, 10 May 2024 04:51:31 +0000
Message-ID: <199024.c2103859475@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2103859475
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this too: Thinkpad P1 gen 3 with a Intel iGPU plus a Quadro T2000, kernel 6.8.6, nvidia drivers 545.29.02.

I'm using offload mode at the moment, but I'd be happy to use prime or reverse prime if it was more stable (I don't even want to use the dGPU at all, it's just that I have to to use external outputs).
