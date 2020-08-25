From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak haskellPackages.dhall-nix
Date: Tue, 25 Aug 2020 01:39:52 +0000
Message-ID: <96093.c679452016@nixpkgs.nixlore.dev>
In-Reply-To: <96093@nixpkgs.nixlore.dev>
References: <96093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96093#issuecomment-679452016
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for explanation.

I updated `dhall-nix` override in `configuration-common.nix` and removed `dhall-nix` from list of broken packages, yet it is still marked as broken and `nix-build` refuses to build it, unless forced. If I force it

````
$ NIXPKGS_ALLOW_BROKEN=1 nix-build -A dhall-nix
````

it builds fine. Can you please instruct what else should I do?
