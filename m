From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waycorner: init at 0.2.1
Date: Sun, 04 Jun 2023 07:54:45 +0000
Message-ID: <235893.rc1216356623@nixpkgs.nixlore.dev>
In-Reply-To: <235893.patch.5dfcee77945a@nixpkgs.nixlore.dev>
References: <235893@nixpkgs.nixlore.dev> <235893.patch.5dfcee77945a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235893#discussion_r1216356623
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waycorner/default.nix b/pkgs/applications/misc/waycorner/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pkg-config
> +, cargo
> +, rustc
> +, fetchFromGitHub
> +, wayland
> +, ...
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
}:

rustPlatform.buildRustPackage rec {
```
