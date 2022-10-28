From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mepo: 0.4.2 -> 1.1, init module
Date: Fri, 28 Oct 2022 21:46:08 +0000
Message-ID: <197275.c1295497335@nixpkgs.nixlore.dev>
In-Reply-To: <197275@nixpkgs.nixlore.dev>
References: <197275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197275#issuecomment-1295497335
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@McSinyx This works for me:
`NIX_PATH=nixos=.:nixpkgs=.:nixos-config=/etc/nixos/configuration.nix nixos-rebuild switch --use-remote-sudo`
You have to be in the nixpkgs tree with the corresponding commits. You may rebase them onto nixos-unstable, so you don't have to rebuild that much.

Regarding Mepo 1.1: I'll take care of this.
