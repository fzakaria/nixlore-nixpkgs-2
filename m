From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 16 Dec 2020 09:05:53 +0000
Message-ID: <105777.c745955269@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-745955269
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-T` defaults to 1. We could set it to `-T$NIX_BUILD_CORES` but I'm not sure if it's worth it, given the small filesize / compression time.
