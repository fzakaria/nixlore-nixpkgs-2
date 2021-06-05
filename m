From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: fix cross by disabling documentation
Date: Sat, 05 Jun 2021 15:59:46 +0000
Message-ID: <125772.c855259547@nixpkgs.nixlore.dev>
In-Reply-To: <125772@nixpkgs.nixlore.dev>
References: <125772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125772#issuecomment-855259547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais 
```
nix-build -A pkgsCross.aarch64-multiplatform.nixUnstableerror: Package ‘nix-2.4pre20210601_5985b8b’ in ~/.cache/nixpkgs-review/pr-125772/nixpkgs/pkgs/tools/package-management/nix/default.nix:160 has invalid meta.outputsT
oInstall, refusing to evaluate.
       The package nix-2.4pre20210601_5985b8b has set meta.outputsToInstall to: out, man

       however nix-2.4pre20210601_5985b8b only has the outputs: out, dev

       and is missing the following ouputs:

         - man
(use '--show-trace' to show detailed location information)
```
