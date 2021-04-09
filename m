From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.5.0 -> 0.6.0; fix darwin build
Date: Fri, 09 Apr 2021 06:03:00 +0000
Message-ID: <118875.rc610366895@nixpkgs.nixlore.dev>
In-Reply-To: <118875.patch.89e0e50e19b0@nixpkgs.nixlore.dev>
References: <118875@nixpkgs.nixlore.dev> <118875.patch.89e0e50e19b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118875#discussion_r610366895
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -46,7 +49,7 @@ rustPlatform.buildRustPackage rec {
>        --replace '"fzf"' '"${fzf}/bin/fzf"'
>    '';
>  
> -  cargoSha256 = "05mp101yk1zkjj1gwbkldizq6f9f8089gqgvq42c4ngq88pc7v9a";
> +  cargoSha256 = "sha256-Hzn01+OhdBrZD1woXN4Pwf/S72Deln1gyyBOWyDC6iM=";

Nit:

```suggestion
  cargoSha256 = "Hzn01+OhdBrZD1woXN4Pwf/S72Deln1gyyBOWyDC6iM=";
```
