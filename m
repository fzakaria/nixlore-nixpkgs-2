From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.mkShell: NIX_ENFORCE_PURITY is set during shellHook, but not afterwards
Date: Mon, 03 Jan 2022 10:31:45 +0000
Message-ID: <153298.c1004000466@nixpkgs.nixlore.dev>
In-Reply-To: <153298@nixpkgs.nixlore.dev>
References: <153298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153298#issuecomment-1004000466
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something that is enforced in nix itself. See 

https://github.com/nixos/nix/blob/b7bfc7ee52dd425e0156f369eb4c05a62358f912/src/nix-build/nix-build.cc#L452
