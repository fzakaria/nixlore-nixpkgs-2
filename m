From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Thu, 29 Dec 2022 23:17:52 +0000
Message-ID: <207135.c1367631656@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1367631656
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, your new bootstrap files match mine now.

I get a sha256sum of `13eb6afd8357066c766952f32e0c2ec399ba9b350cbce19c97750bcabf2b1bbe` for `bootstrap-tools.tar.xz` and `86e84e9c79a809d24cf57441728349f2632e4e5be3999f57946eb2b7ae695918` for `busybox`.

Please add the nixpkgs hash you used (`dac3b0d87329edf225ea7d2ed68b9ab79ca8c53b`), command (`nix build -f ./pkgs/stdenv/linux/make-bootstrap-tools.nix bootstrapFiles`), and clarification that you made the modification to `pkgs/top-level/all-packages.nix` to the commit message. Looks like that stuff got dropped when you rebased.

I'm not quite ready to declare this the path forward (been researching alternatives today) but if we do, then all that remains I think is to have your files uploaded to tarballs.nixos.org, stick in the official links, and merge this.
