From: "sebkur" <sebkur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: use tor binary shipped by upstream
Date: Tue, 25 Jul 2023 14:53:39 +0000
Message-ID: <245398.c1649997576@nixpkgs.nixlore.dev>
In-Reply-To: <245398@nixpkgs.nixlore.dev>
References: <245398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245398#issuecomment-1649997576
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the system tor package also does depend on `zstd` and `ldd` reports that it can be resolved for that successfully: https://github.com/NixOS/nixpkgs/blob/adcbabfac262e3adbfe868ec7be20ab816c56c59/pkgs/tools/security/tor/default.nix
