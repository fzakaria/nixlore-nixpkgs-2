From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: add more coc-nvim extensions
Date: Sun, 13 Dec 2020 17:12:42 +0000
Message-ID: <106621.c744038252@nixpkgs.nixlore.dev>
In-Reply-To: <106621@nixpkgs.nixlore.dev>
References: <106621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106621#issuecomment-744038252
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what's bit more problematic is how `util-linux` is replaced with `utillinux`, undoing recent changes made in https://github.com/NixOS/nixpkgs/pull/104776.

This seems to have been fixed in node2nix with https://github.com/svanderburg/node2nix/pull/215, but it's not released yet.
