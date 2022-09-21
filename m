From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 3.0.7 -> 3.1.1
Date: Wed, 21 Sep 2022 19:58:49 +0000
Message-ID: <188170.c1254166657@nixpkgs.nixlore.dev>
In-Reply-To: <188170@nixpkgs.nixlore.dev>
References: <188170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188170#issuecomment-1254166657
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: Function called without required argument "ldap" at /home/lass/.cache/nixpkgs-review/pr-188170/nixpkgs/pkgs/servers/etebase/default.nix:3, did you mean "dap", "ldap3" or "rdap"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/vg40yk2wrrjnj8xlr85mb47lanvalawv-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpj5smbzgp; }) failed to run, /tmp/tmpj5smbzgp was stored inspection
https://github.com/NixOS/nixpkgs/pull/188170 failed to build
