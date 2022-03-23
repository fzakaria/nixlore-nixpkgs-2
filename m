From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Wed, 23 Mar 2022 02:33:29 +0000
Message-ID: <163924.rc832792027@nixpkgs.nixlore.dev>
In-Reply-To: <163924.patch.d2f268745a44@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev> <163924.patch.d2f268745a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#discussion_r832792027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
> @@ -79,6 +80,8 @@ in rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/casperstorm/ajour";
>      changelog = "https://github.com/casperstorm/ajour/blob/master/CHANGELOG.md";
>      license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
```
buildRustPackage sets already darwin+linux.
