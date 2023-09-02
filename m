From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update android studio
Date: Sat, 02 Sep 2023 11:33:45 +0000
Message-ID: <251840.rc1313811940@nixpkgs.nixlore.dev>
In-Reply-To: <251840.patch.1c7fe3d70399@nixpkgs.nixlore.dev>
References: <251840@nixpkgs.nixlore.dev> <251840.patch.1c7fe3d70399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251840#discussion_r1313811940
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
> @@ -10,16 +10,16 @@ let
> [...]
> +    version = "2023.1.1.17"; # "Android Studio Hedgehog (2023.3.1)"
> +    sha256Hash = "sha256-0sN+B1RxxlbgxXrEs8gft4qjvIYtazJS6DllHZ2h768=";
>    };
>    latestVersion = {
> -    version = "2023.1.1.14"; # Android Studio Hedgehog (2023.1.1) Canary 14
> -    sha256Hash = "sha256-MgZDUpRyM0XDfgqfYjtJJyG2CBaNB06PgtoJltDwNwk=";
> +    version = "2023.2.1.1"; # Android Studio Iguana (2023.2.1) Canary 1
> +    sha256Hash = "sha256-7ub9GkJd9J37nG2drXOuU7r4w/gI+m9nlWANqIk2ddk=";

Seems like there is a mistake with the  Canary version in the comment shouldn't it be 15?
