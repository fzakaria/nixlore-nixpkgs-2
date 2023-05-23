From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Tue, 23 May 2023 13:59:07 +0000
Message-ID: <233386.c1559443675@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1559443675
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to making sure in a `nix-repl` that `lib.converge` function works as expected, with `raito.nix` from [my comment at #232679](https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1556761770), I added a nixos test that makes sure that no `syncthing-init.service` service is created when no `settings` are defined. I also checked manually that if I add a `settings.options.relaysEnabled = true;` then the test I added fails.
