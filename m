From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/harmonia: init service
Date: Tue, 09 May 2023 10:36:28 +0000
Message-ID: <230550.rc1188462284@nixpkgs.nixlore.dev>
In-Reply-To: <230550.rc1187907219@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev> <230550.rc1187907219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550#discussion_r1188462284
X-GitHub-Login: Mic92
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

done.
