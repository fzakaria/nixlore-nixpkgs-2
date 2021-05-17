From: "cpakkala" <cpakkala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Mon, 17 May 2021 21:15:08 +0000
Message-ID: <106758.c842644399@nixpkgs.nixlore.dev>
In-Reply-To: <106758@nixpkgs.nixlore.dev>
References: <106758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106758#issuecomment-842644399
X-GitHub-Login: cpakkala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem and this fixed it.  I think we, who have to compile our systems (non-standard nix dir location) without sandboxing (work permission restrictions; no I can't use proot or the like; big brother doesn't allow user namespace in kernel) are, and forever will be, the red-headed step-children.
