From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Sun, 26 Mar 2023 00:31:00 +0000
Message-ID: <221716.rc1148454288@nixpkgs.nixlore.dev>
In-Reply-To: <221716.rc1148454127@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev> <221716.rc1148454127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#discussion_r1148454288
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zenith/default.nix b/pkgs/tools/system/zenith/default.nix
> @@ -26,7 +26,13 @@ rustPlatform.buildRustPackage rec {
>      rm .cargo/config
>    '';
>  
> -  cargoHash = "sha256-2VgyUVBcmSlmPSqAWrzWjH5J6Co/rAC9EQCckYzfW2o=";
> +  cargoDeps = rustPlatform.importCargoLock {

Done
