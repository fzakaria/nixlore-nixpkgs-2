From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: fix broken links to public assets
Date: Sun, 19 Feb 2023 02:37:40 +0000
Message-ID: <217025.c1435824282@nixpkgs.nixlore.dev>
In-Reply-To: <217025@nixpkgs.nixlore.dev>
References: <217025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217025#issuecomment-1435824282
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we change: https://github.com/NixOS/nixpkgs/blob/042598f1989709751cab749a94dffdba9e926593/nixos/modules/services/web-apps/outline.nix#L784

To `${cfg.package}/share/outline`

Move everything in `build` up a level and revert https://github.com/NixOS/nixpkgs/commit/06a70adfa9c6f303306a595bb675465e40080311.
