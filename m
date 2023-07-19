From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llama.cpp
Date: Wed, 19 Jul 2023 17:53:31 +0000
Message-ID: <224921.c1642510392@nixpkgs.nixlore.dev>
In-Reply-To: <224921@nixpkgs.nixlore.dev>
References: <224921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224921#issuecomment-1642510392
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, does anyone know how to allow user to decide if they can use cuda? In `default.nix`, we can

```nix
{ lib, pkgs, cuda ? true }:
pkgs.stdenv.mkDerivation
{
  ...
}
```

Then user can override it. How to provide similar choice in `flake.nix`?
