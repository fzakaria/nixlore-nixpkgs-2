From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Thu, 20 Jun 2024 19:44:34 +0000
Message-ID: <252310.c2181407592@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2181407592
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My normal approach when adding new hardening flags is to add them to `hardeningUnsupportedFlags` in `pkgs/stdenv/linux/bootstrap-tools/default.nix` & `pkgs/stdenv/linux/bootstrap-tools-musl/default.nix`, then it doesn't matter what the bootstrap compiler supports.
