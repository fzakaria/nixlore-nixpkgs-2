From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RISC-V linux cross compilation failing since staging-next merge
Date: Thu, 21 Apr 2022 23:43:26 +0000
Message-ID: <169278.c1105860200@nixpkgs.nixlore.dev>
In-Reply-To: <169278@nixpkgs.nixlore.dev>
References: <169278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169278#issuecomment-1105860200
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, adding ``stdenv = pkgs.overrideCC pkgs.stdenv pkgs.buildPackages.gcc11;`` to the proper entry in ``linux-kernels.nix`` fixes this.
