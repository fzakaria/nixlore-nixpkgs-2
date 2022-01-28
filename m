From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Fri, 28 Jan 2022 23:45:51 +0000
Message-ID: <156663.c1024747794@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1024747794
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/eval/1740837#tabs-removed

Looks like the various `nix` versions (`nixUnstable`, `nix_2_*`) are no longer evaluated (as expected) but `nixVersions.*` doesn't seem to be evaluated either? So they are only being built if they are the closure of another package that is built on hydra?
