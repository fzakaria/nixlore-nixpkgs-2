From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage-crypto: 0.11.0 -> 0.11.1
Date: Sat, 15 Jul 2023 14:23:09 +0000
Message-ID: <243454.c1636783763@nixpkgs.nixlore.dev>
In-Reply-To: <243454@nixpkgs.nixlore.dev>
References: <243454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243454#issuecomment-1636783763
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mirage-crypto has a lot of reverse dependencies and subpackages. It appears you tested neither before merging? `ocamlPackages` is hidden from hydra and ofborg, so rebuild reports are inaccurate.
