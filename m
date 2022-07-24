From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tere: init at 1.1.0
Date: Sun, 24 Jul 2022 17:13:09 +0000
Message-ID: <182654.rc928287510@nixpkgs.nixlore.dev>
In-Reply-To: <182654.patch.bf182e4decd7@nixpkgs.nixlore.dev>
References: <182654@nixpkgs.nixlore.dev> <182654.patch.bf182e4decd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182654#discussion_r928287510
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec
> +  {

Please make the formatting look like this (see [here](https://github.com/NixOS/nixpkgs/blob/f768f101891cf5c40601ffeb66342f6478ed1d06/pkgs/tools/text/ripgrep/default.nix) to see how your formatting should look like (2 spaces instead of 4 for the keys)):

```suggestion
rustPlatform.buildRustPackage rec {
```
