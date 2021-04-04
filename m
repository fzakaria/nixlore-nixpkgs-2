From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env --upgrade` upgrades 'nix-2.3.10' to 'nix-2.3.10-x86_64-unknown-linux-musl'
Date: Sun, 04 Apr 2021 19:43:28 +0000
Message-ID: <118481.c813089120@nixpkgs.nixlore.dev>
In-Reply-To: <118481@nixpkgs.nixlore.dev>
References: <118481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118481#issuecomment-813089120
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env --upgrade upgrading packages to different packages because their name looks like a version bump is well known and not really fixable. cc https://github.com/NixOS/nixos-homepage/issues/672
My opinionated advice: use home-manager.

The fact that nix-2.3.10-x86_64-unknown-linux-musl is broken may be viewed as a separate issue deserving further investigation.
