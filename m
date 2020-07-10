From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops-1.7 sub-dependency python2.7-Pillow-6.2.2 build fails on macOS
Date: Fri, 10 Jul 2020 00:28:33 +0000
Message-ID: <92818.c656415993@nixpkgs.nixlore.dev>
In-Reply-To: <92818@nixpkgs.nixlore.dev>
References: <92818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92818#issuecomment-656415993
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be related to the changes I made, and it looks like @jonringer froze at 6.2.2 _after_ I changed the expression.

Maybe if we replace the current (frozen) [6.nix](https://github.com/NixOS/nixpkgs/blob/7abf70b244b7a0d599729a6ae2222b81cb861704/pkgs/development/python-modules/pillow/6.nix) with the contents of the [previous (6.2.2) expression](https://github.com/NixOS/nixpkgs/blob/f342b667a50798670ce3dd7e5d975c96009e5ea3/pkgs/development/python-modules/pillow/default.nix), this might be enough to resolve the issue.
