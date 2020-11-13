From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-overlayfs: Propagate fuse3
Date: Fri, 13 Nov 2020 01:15:08 +0000
Message-ID: <103608.c726443614@nixpkgs.nixlore.dev>
In-Reply-To: <103608@nixpkgs.nixlore.dev>
References: <103608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103608#issuecomment-726443614
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think this was wrong, so I'll close this issue.

> Have you checked that this patch works on non-NixOS?

It would be necessary to wrap the program to add fuse to PATH, but no other FUSE packages do that. Installing `fuse` using `nix-env -i` on Ubuntu 18.04 LTS worked.
