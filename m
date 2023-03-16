From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.mwprocapture: 1.3.0.4236 -> 1.3.0.4328
Date: Thu, 16 Mar 2023 15:28:39 +0000
Message-ID: <221209.c1472200314@nixpkgs.nixlore.dev>
In-Reply-To: <221209@nixpkgs.nixlore.dev>
References: <221209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221209#issuecomment-1472200314
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, remove:

> broken = kernel.kernelAtLeast "5.16";

And build with `nixpkgs-review` (`nix-shell -p nixpkgs-review`), such as:

> nixpkgs-review pr --post-result 221209

Then, broken packages have to marked broken. Unless some dependency is already marked broken.
