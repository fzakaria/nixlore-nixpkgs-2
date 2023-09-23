From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: 0.6.1 -> 0.6.2
Date: Sat, 23 Sep 2023 08:03:25 +0000
Message-ID: <256842.rc1334940493@nixpkgs.nixlore.dev>
In-Reply-To: <256842.patch.a1f8a4f99a4c@nixpkgs.nixlore.dev>
References: <256842@nixpkgs.nixlore.dev> <256842.patch.a1f8a4f99a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256842#discussion_r1334940493
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -28,13 +28,13 @@ lib.checkListOfEnum "${pname}: tweaks" validTweaks tweaks
> [...]
> +  version = "0.6.2";
>  
>    src = fetchFromGitHub {
>      owner = "catppuccin";
>      repo = "gtk";
>      rev = "v${version}";
> -    sha256 = "sha256-b03V/c2do5FSm4Q0yN7V0RuoQX1fYsBd//Hj3R5MESI=";
> +    sha256 = "sha256-BjdPe3wQBSVMYpeCifq93Cqt/G4bzsZYgOPBTilHqD8=";

```suggestion
    hash = "sha256-BjdPe3wQBSVMYpeCifq93Cqt/G4bzsZYgOPBTilHqD8=";
```
