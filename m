From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/harmonia: init service
Date: Tue, 09 May 2023 21:37:50 +0000
Message-ID: <230550.rc1189157648@nixpkgs.nixlore.dev>
In-Reply-To: <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
References: <230550@nixpkgs.nixlore.dev> <230550.patch.76ffeaf06cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230550#discussion_r1189157648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
> @@ -35,12 +36,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>    meta = with lib; {
>      description = "Nix binary cache";
> -    homepage = "https://github.com/helsinki-systems/harmonia";
> +    homepage = "https://github.com/nix-community/harmonia";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ fab ];
> +    maintainers = with maintainers; [ fab mic92 ];

```suggestion
    maintainers = with maintainers; [ mic92 ];
```
