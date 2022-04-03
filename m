From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Sun, 03 Apr 2022 15:16:58 +0000
Message-ID: <162385.c1086889663@nixpkgs.nixlore.dev>
In-Reply-To: <162385@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#issuecomment-1086889663
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @symphorien, I will fix things a bit later or tomorrow

Since I created this some time ago I can't remember why I needed to upgrade metrics, but metrics-mirage was removed from upstream because "it's not needed".

Pycaml was probably added because of a bad rebase on my part, I will remove it.

The dune change was deliberately put in a separate commit so that we could easily remove it. I hoped some other more general fix would supersede it, the problem is that we now have to move all checkInputs to buildInputs as well in this PR.
