From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pari: 2.13.4 -> 2.15.1
Date: Mon, 28 Nov 2022 12:34:30 +0000
Message-ID: <192525.c1329000989@nixpkgs.nixlore.dev>
In-Reply-To: <192525@nixpkgs.nixlore.dev>
References: <192525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192525#issuecomment-1329000989
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

giac's testsuite doesn't work on aarch64-darwin, so I marked it as broken on this platform. This was previously masked by the fact that PARI (a giac dependency) was broken too, but giac failures on aarch64-darwin are not a regression and aren't Nix-specific: https://trac.sagemath.org/ticket/34537#comment:65.

cc @symphorien
