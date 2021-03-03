From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 03 Mar 2021 21:21:33 +0000
Message-ID: <113406.c790063348@nixpkgs.nixlore.dev>
In-Reply-To: <113406@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#issuecomment-790063348
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All packages fail to build because python3Packages.furl fails to build https://termbin.com/lkli

Thanks a lot for bringing this up. With `nix-build -A python3Packages.furl` the tests seems to pass at least locally for me. I have the failing tests excluded for now.
