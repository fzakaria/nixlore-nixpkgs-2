From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 18:26:12 +0000
Message-ID: <123557.r662441666@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#pullrequestreview-662441666
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked the downloads
```
$ nix build -f. --argstr system aarch64-darwin stdenv.bootstrapTools
[2 built, 3 copied (0.4 MiB), 75.5 MiB DL]
error: a 'aarch64-darwin' with features {} is required to build '/nix/store/7kcayxwk8khycxw1agmcyfm9vpsqpw4s-bootstrap-tools.drv' ...
```
and that plain hashes of the resulting paths match what [hydra](https://hydra.nixos.org/build/143059349#tabs-details) built, by manual sha256sum.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
