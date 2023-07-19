From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: unstable-2022-12-09 -> unstable-2023-05-26
Date: Wed, 19 Jul 2023 16:45:44 +0000
Message-ID: <244163.rc1268343849@nixpkgs.nixlore.dev>
In-Reply-To: <244163.patch.fda612bb4807@nixpkgs.nixlore.dev>
References: <244163@nixpkgs.nixlore.dev> <244163.patch.fda612bb4807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244163#discussion_r1268343849
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gruvbox-gtk-theme/default.nix b/pkgs/data/themes/gruvbox-gtk-theme/default.nix
> @@ -6,13 +6,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Fausto-Korpsvart";
>      repo = "Gruvbox-GTK-Theme";
> -    rev = "c3172d8dcba66f4125a014d280d41e23f0b95cad";
> -    sha256 = "1411mjlcj1d6kw3d3h1w9zsr0a08bzl5nddkkbv7w7lf67jy9b22";
> +    rev = "c0b7fb501938241a3b6b5734f8cb1f0982edc6b4";
> +    sha256 = "sha256-Y+6HuWaVkNqlYc+w5wLkS2LpKcDtpeOpdHnqBmShm5Q=";

```suggestion
    hash = "sha256-Y+6HuWaVkNqlYc+w5wLkS2LpKcDtpeOpdHnqBmShm5Q=";
```
