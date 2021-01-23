From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: Split out "bin" and "man" outputs
Date: Sat, 23 Jan 2021 21:41:09 +0000
Message-ID: <97070.c766183897@nixpkgs.nixlore.dev>
In-Reply-To: <97070@nixpkgs.nixlore.dev>
References: <97070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97070#issuecomment-766183897
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, if it helps for packaging and cross compiling `nix`, I think it's definitely worth it patching this in for us. Having to override `lowdown` in the nix flake shouldn't be necessary, really.

I'll see if I find the time and motivation to maybe patch this in upstream, we'll see.

I think the question that remains is the question of the default output.
