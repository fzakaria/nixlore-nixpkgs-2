From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.2.0 -> 4.5.0
Date: Fri, 14 Jul 2023 07:52:37 +0000
Message-ID: <243155.rc1263420918@nixpkgs.nixlore.dev>
In-Reply-To: <243155.patch.c033b637a367@nixpkgs.nixlore.dev>
References: <243155@nixpkgs.nixlore.dev> <243155.patch.c033b637a367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243155#discussion_r1263420918
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -10,13 +10,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "raylib";
> -  version = "4.2.0";
> +  version = "4.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "raysan5";
>      repo = pname;

```suggestion
    repo = "raylib";
```
