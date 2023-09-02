From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update android studio
Date: Sat, 02 Sep 2023 16:55:20 +0000
Message-ID: <251840.rc1313906968@nixpkgs.nixlore.dev>
In-Reply-To: <251840.rc1313811940@nixpkgs.nixlore.dev>
References: <251840@nixpkgs.nixlore.dev> <251840.rc1313811940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251840#discussion_r1313906968
X-GitHub-Login: daneov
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

Not as far as I understand: `Giraffe` went to stable, `Hedgehog` to beta and `Iguana` became canary.

With `Iguana` the minor was incremented and patch was reset to 1:

![image](https://github.com/NixOS/nixpkgs/assets/7900887/bbdbff19-0ebb-4223-9f9a-59f1d60b4184)

Source: https://developer.android.com/studio/preview
