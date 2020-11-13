From: "aditsachde" <aditsachde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: dns not working (reply from unexpected source)
Date: Fri, 13 Nov 2020 07:09:44 +0000
Message-ID: <98766.c726566838@nixpkgs.nixlore.dev>
In-Reply-To: <98766@nixpkgs.nixlore.dev>
References: <98766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98766#issuecomment-726566838
X-GitHub-Login: aditsachde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having some different issues with networking, where all requests are resulting in a socket error or i/o timeouts, seemingly across all pods, but for sure with coredns and ingress-nginx, both on k3s on unstable, as well as #101744, so I can't say whether or not the PR solves the kernel issues. 

I've managed to have tons of networking issues with K3s on Ubuntu, as well as NixOS, with only K3OS working reliability. I'd love to get to the bottom of it, but I'm really not sure where to start debugging.
