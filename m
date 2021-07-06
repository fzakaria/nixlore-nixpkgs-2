From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Tue, 06 Jul 2021 12:25:20 +0000
Message-ID: <95903.c874714686@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-874714686
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for not trying `2.3.14`, but `2.4pre20210705_1f93084` from https://hydra.nixos.org/eval/1684067 installed cleanly in multi-user mode and appears to be working perfectly on my M1 MBP.

I've also had great luck with using the Flakes and the new `nix` commands for mixing Intel and Arm packages, e.g., `nix profile install nixpkgs#ripgrep` defaults to aarch64, while `nix profile install nixpkgs#legacyPackages.x86_64-darwin.neovim` pulls in x86_64 binaries.
