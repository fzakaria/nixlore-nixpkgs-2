From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Tue, 17 Jan 2023 23:26:38 +0000
Message-ID: <211120.c1386228521@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1386228521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to preproduce this locally with ``nix-build -E 'with import ./. { system = "armv7l-linux"; }; pkgs.stdenv.__bootPackages.gnum4' --check`` which succeeded. So I think this could be a problem on your side. Do you have the sandbox on? Can you try the PR I linked?
