From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Thu, 19 Nov 2020 00:44:25 +0000
Message-ID: <103501.c730049192@nixpkgs.nixlore.dev>
In-Reply-To: <103501@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#issuecomment-730049192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that only nativeBuildInputs have shell completion from this, however, most examples use `buildInputs`.

nix manual: https://nixos.org/manual/nix/unstable/command-ref/nix-shell.html
wiki: https://nixos.wiki/wiki/Development_environment_with_nix-shell
wiki / cachix: https://nixos.wiki/wiki/Caching_nix_shell_build_inputs

I don't think this is a blocker, but we should probably update the documentation examples so that people get expected behavior
