From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] tailscale: 1.4.4 -> 1.8.3
Date: Thu, 06 May 2021 23:43:16 +0000
Message-ID: <121400.c833949668@nixpkgs.nixlore.dev>
In-Reply-To: <121400@nixpkgs.nixlore.dev>
References: <121400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121400#issuecomment-833949668
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tailscale 1.8 requires Go 1.16, which I suspect isn't backported to 20.09 - or at least is not whatever we pick as the build dependency.

We did backport Go 1.16 to release 20.09 you just have to pin tailscale to use it. https://github.com/NixOS/nixpkgs/blob/release-20.09/pkgs/development/compilers/go/1.16.nix
