From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 2.0.0 -> 3.0.0
Date: Tue, 16 Aug 2022 11:49:26 +0000
Message-ID: <186935.rc946678229@nixpkgs.nixlore.dev>
In-Reply-To: <186935.patch.d6ed6a2b8b62@nixpkgs.nixlore.dev>
References: <186935@nixpkgs.nixlore.dev> <186935.patch.d6ed6a2b8b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186935#discussion_r946678229
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/alejandra/default.nix b/pkgs/tools/nix/alejandra/default.nix
> @@ -27,6 +27,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/kamadorueda/alejandra";
>      changelog = "https://github.com/kamadorueda/alejandra/blob/${version}/CHANGELOG.md";
>      license = licenses.unlicense;
> -    maintainers = with maintainers; [ _0x4A6F kamadorueda ];
> +    maintainers = with maintainers; [ _0x4A6F kamadorueda Sciencentistguy ];

I think this broke evaluation.
```suggestion
    maintainers = with maintainers; [ _0x4A6F kamadorueda sciencentistguy ];
```
