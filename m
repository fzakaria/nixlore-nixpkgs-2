From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Wed, 23 Mar 2022 02:07:08 +0000
Message-ID: <165303.rc832774979@nixpkgs.nixlore.dev>
In-Reply-To: <165303.patch.e0476d93fe71@nixpkgs.nixlore.dev>
References: <165303@nixpkgs.nixlore.dev> <165303.patch.e0476d93fe71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165303#discussion_r832774979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/linux.nix b/pkgs/applications/editors/jetbrains/linux.nix
> @@ -3,20 +3,20 @@
> [...]
> +{ pname, product, productShort ? product, version, src, wmClass, jdk, meta, extraLdPath ? [], extraWrapperArgs ? [] }@args:
>  
>  with lib;
>  
>  let loName = toLower productShort;
>      hiName = toUpper productShort;
> -    mainProgram = concatStringsSep "-" (init (splitString "-" name));
> +    mainProgram = concatStringsSep "-" (init (splitString "-" pname));

```suggestion
```
mainProgram looks like it was pname already or am I missing something?
