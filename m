From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: fix missing JDK in PATH
Date: Mon, 21 Mar 2022 10:07:30 +0000
Message-ID: <164568.rc830932217@nixpkgs.nixlore.dev>
In-Reply-To: <164568.patch.bc6912323b41@nixpkgs.nixlore.dev>
References: <164568@nixpkgs.nixlore.dev> <164568.patch.bc6912323b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164568#discussion_r830932217
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -18,13 +18,18 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
>  
>    meta = {
>      description = "kotlin language server";
>      longDescription = ''
>        About Kotlin code completion, linting and more for any editor/IDE
>        using the Language Server Protocol Topics'';
> +    maintainers = with maintainers; [ vtuan10 ];

```suggestion
    maintainers = with lib.maintainers; [ vtuan10 ];
```
