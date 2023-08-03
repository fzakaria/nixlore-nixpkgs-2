From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nil: add meta.mainProgram
Date: Thu, 03 Aug 2023 13:47:52 +0000
Message-ID: <246967.rc1283233599@nixpkgs.nixlore.dev>
In-Reply-To: <246967.patch.43d161713790@nixpkgs.nixlore.dev>
References: <246967@nixpkgs.nixlore.dev> <246967.patch.43d161713790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246967#discussion_r1283233599
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nil/default.nix b/pkgs/development/tools/language-servers/nil/default.nix
> @@ -26,11 +26,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>      description = "Yet another language server for Nix";
>      homepage = "https://github.com/oxalica/nil";
>      changelog = "https://github.com/oxalica/nil/releases/tag/${version}";
> -    license = with licenses; [ mit asl20 ];
> -    maintainers = with maintainers; [ figsoda oxalica ];
> +    license = with lib.licenses; [ mit asl20 ];
> +    maintainers = with lib.maintainers; [ figsoda oxalica ];
> +    mainPackage = "nil";

```suggestion
    mainProgram = "nil";
```
