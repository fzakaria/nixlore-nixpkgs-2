From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odoo: 20220506 -> 20230317
Date: Sun, 26 Mar 2023 06:14:10 +0000
Message-ID: <223179.r1357952215@nixpkgs.nixlore.dev>
In-Reply-To: <223179@nixpkgs.nixlore.dev>
References: <223179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223179#pullrequestreview-1357952215
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to build: 

[nix-shell:~/.cache/nixpkgs-review/pr-223179/nixpkgs]$ ./result/bin/odoo  --version
Odoo Server 15.0-20230317

but I had to set `NIXPKGS_ALLOW_INSECURE=1 nix-build -A odoo`. Also the nixos tests runs: `NIXPKGS_ALLOW_INSECURE=1  nix-build nixos/tests/odoo.nix`

Reviewed-by: Mic92 <Mic92@users.noreply.github.com>
