From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 12 Feb 2021 20:00:50 +0000
Message-ID: <110615.c778422017@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-778422017
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know yet why but `nix-build nixos/tests/installed-tests/default.nix -A pipewire` fails with infinite recursion. This is also what ofborg complains about. Otherwise the PR now looks good to me.
