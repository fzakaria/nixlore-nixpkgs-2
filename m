From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5: set default session to plasma X11 and fix sddm
Date: Fri, 29 Oct 2021 14:50:56 +0000
Message-ID: <143673.c954806894@nixpkgs.nixlore.dev>
In-Reply-To: <143673@nixpkgs.nixlore.dev>
References: <143673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143673#issuecomment-954806894
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.sddm
- libsForQt514.sddm

  1 package failed to build:

- nixos-install-tools

  1 package built:

- sddm (libsForQt5.sddm)

Kind of strange that `nixos-install-tools` failed. I can successfully build it with `nix build -f . nixos-install-tools` without problem.
