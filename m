From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: 1.19.0 -> 1.20.0
Date: Mon, 29 Mar 2021 11:38:07 +0000
Message-ID: <117931.rc603221462@nixpkgs.nixlore.dev>
In-Reply-To: <117931.patch.655ff2710146@nixpkgs.nixlore.dev>
References: <117931@nixpkgs.nixlore.dev> <117931.patch.655ff2710146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117931#discussion_r603221462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden_rs/default.nix b/pkgs/tools/security/bitwarden_rs/default.nix
> @@ -8,7 +8,7 @@ let
>  
>  in rustPlatform.buildRustPackage rec {
>    pname = "bitwarden_rs";
> -  version = "1.19.0";
> +  version = "1.20.0";
>  
>    src = fetchFromGitHub {
>      owner = "dani-garcia";

You forgot to update the src hash.
