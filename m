From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2022-12-05 -> 2022-12-23
Date: Tue, 17 Jan 2023 00:38:51 +0000
Message-ID: <207649.rc1071648279@nixpkgs.nixlore.dev>
In-Reply-To: <207649.patch.72e96db83d7f@nixpkgs.nixlore.dev>
References: <207649@nixpkgs.nixlore.dev> <207649.patch.72e96db83d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207649#discussion_r1071648279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
> @@ -126,13 +126,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "hydra";
> -  version = "unstable-2022-12-05";
> +  version = "2022-12-23";

Why was that changed back?

Edit: oh, because it is already in the attr. We should remove that. There is no ``hydra``.
