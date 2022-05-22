From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Sun, 22 May 2022 18:16:44 +0000
Message-ID: <172749.c1133947671@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1133947671
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed in the meantime that also some `coqPackages.*` also now regressed in a similar way; example: https://hydra.nixos.org/build/177668313  Still, this revert really did avoid the mass lua failure.
