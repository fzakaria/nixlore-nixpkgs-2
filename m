From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: fix input tarball non-reproducibility
Date: Fri, 06 May 2022 16:41:54 +0000
Message-ID: <171832.c1119802969@nixpkgs.nixlore.dev>
In-Reply-To: <171832@nixpkgs.nixlore.dev>
References: <171832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171832#issuecomment-1119802969
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I solved it for another package but I don't think it will work in this case: https://github.com/NixOS/nixpkgs/blob/d21c94cd35ab90d237a768cbce4a1376c339f705/pkgs/development/python-modules/pikepdf/default.nix#L41
