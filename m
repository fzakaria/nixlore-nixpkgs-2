From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 16:44:24 +0000
Message-ID: <124866.rc641959046@nixpkgs.nixlore.dev>
In-Reply-To: <124866.rc641946484@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.rc641946484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641959046
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,63 @@
> [...]
> +       {
> +         description = "Flake demo";
> +
> +         inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
> +
> +         outputs = { self, nixpkgs, flake-utils }:
> +           nixpkgs.lib.eachDefaultSystem (pkgs:
> +             rec {

Sure. It's just an example. I can change it.
