From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.2.0 -> 4.5.0
Date: Fri, 14 Jul 2023 07:52:27 +0000
Message-ID: <243155.rc1263420745@nixpkgs.nixlore.dev>
In-Reply-To: <243155.patch.c033b637a367@nixpkgs.nixlore.dev>
References: <243155@nixpkgs.nixlore.dev> <243155.patch.c033b637a367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243155#discussion_r1263420745
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "4.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "raysan5";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-aMIjywcQxki0cKlNznPAMfvrtGj3qcR95D4/BDuPZZM=";
> +    sha256 = "sha256-Uqqzq5shDp0AgSBT5waHBNUkEu0LRj70SNOlR5R2yAM=";

```suggestion
    hash = "sha256-Uqqzq5shDp0AgSBT5waHBNUkEu0LRj70SNOlR5R2yAM=";
```
