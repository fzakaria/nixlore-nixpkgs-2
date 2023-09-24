From: "Pegasust" <Pegasust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua/liblpeg: init at 1.0.2-1
Date: Sun, 24 Sep 2023 02:46:48 +0000
Message-ID: <257003.c1732461951@nixpkgs.nixlore.dev>
In-Reply-To: <257003@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003#issuecomment-1732461951
X-GitHub-Login: Pegasust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` locally and it seems about 3.2k package are being built, 2.5k of which are being copies, I assume via nixos' binary cache, which yields about 700 packages being affected. Do I need to [perform rebase to staging branch](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)?
