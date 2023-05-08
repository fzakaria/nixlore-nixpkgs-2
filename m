From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/harmonia: init service
Date: Mon, 08 May 2023 21:18:25 +0000
Message-ID: <230550.rc1187907219@nixpkgs.nixlore.dev>
In-Reply-To: <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev> <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550#discussion_r1187907219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
> @@ -35,6 +36,7 @@ rustPlatform.buildRustPackage rec {
>      updateScript = nix-update-script {
>        extraArgs = [ "--version-regex" "harmonia-v(.*)" ];
>      };
> +    tests = { inherit (nixosTests) harmonia; };
>    };
>  
>    meta = with lib; {

I just noticed that the meta section needs an update
