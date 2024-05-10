From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Fri, 10 May 2024 16:34:57 +0000
Message-ID: <199024.c2104905474@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2104905474
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does nouveau automatically and completely disable the dGPU when you are not using external outputs

Depends what you mean by "completely"

It goes into d3cold until "probed" or "used" (even probing xrandr or lspci sends it to d0 for a short while) -- I don't know the details of how any of this works.
