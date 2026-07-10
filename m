From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debugging NixOS tests
Date: Fri, 10 Jul 2026 13:12:18 +0000
Message-ID: <125359.c4935674578@nixpkgs.nixlore.dev>
In-Reply-To: <125359@nixpkgs.nixlore.dev>
References: <125359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125359#issuecomment-4935674578
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue we have this in place by now.

* Debug hook that allows to enter test-scripts via remote_pdb inside a nix-build: https://nixos.org/manual/nixos/stable/#test-opt-enableDebugHook
* sshing into machiens, both in interactive and nix-build runs: https://nixos.org/manual/nixos/stable/#test-opt-sshBackdoor.enable

Closing as fixed.
