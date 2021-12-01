From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-theme: 20200916 -> 20210322
Date: Wed, 01 Dec 2021 23:50:16 +0000
Message-ID: <148220.rc760659167@nixpkgs.nixlore.dev>
In-Reply-To: <148220.patch.5b0af75786ec@nixpkgs.nixlore.dev>
References: <148220@nixpkgs.nixlore.dev> <148220.patch.5b0af75786ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148220#discussion_r760659167
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/materia-theme/default.nix b/pkgs/data/themes/materia-theme/default.nix
> @@ -47,7 +39,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Material Design theme for GNOME/GTK based desktop environments";
> +    description =
> +      "Material Design theme for GNOME/GTK based desktop environments";

```suggestion
    description = "Material Design theme for GNOME/GTK based desktop environments";
```
