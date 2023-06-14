From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: fix crossSystem localSystem comparison
Date: Wed, 14 Jun 2023 21:56:50 +0000
Message-ID: <237427.c1592044314@nixpkgs.nixlore.dev>
In-Reply-To: <237427@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427#issuecomment-1592044314
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now you could fix your example by setting the nixpkgs.pkgs option instead of the nixosSystem pkgs argument.

This seems to me missing the binary cache, I am rebuilding too many things. Tried both `localSystem.system = "x86_64-linux"` and `localSystem = "x86_64-linux"`.

This is not a problem when I pass `pkgs` to `nixosSystem` and manually set the option `config.nixpkgs.hostPlatform`.
