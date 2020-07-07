From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Tue, 07 Jul 2020 23:10:58 +0000
Message-ID: <90695.c655185329@nixpkgs.nixlore.dev>
In-Reply-To: <90695@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#issuecomment-655185329
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poetry2nix only uses IFD [if `builtins.fromTOML` isn't available](https://github.com/nix-community/poetry2nix/blob/e04e78308a11d7ca88ae52d3594f0c61117e8d67/lib.nix#L50-L69), see . And `builtins.fromTOML` has been [available since Nix 2.1](https://nixos.org/nix/manual/#ssec-relnotes-2.1). Recently the minimum required Nix version for nixpkgs [has been bumped to 2.2](https://github.com/NixOS/nixpkgs/pull/89476), so using poetry2nix should be allowed. I think ofborg just uses an older Nix version for the evaluation (cc @grahamc)
