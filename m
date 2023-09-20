From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspelling: unstable-2023-07-17 -> 0.2.0
Date: Wed, 20 Sep 2023 13:20:10 +0000
Message-ID: <256285.rc1331622842@nixpkgs.nixlore.dev>
In-Reply-To: <256285.patch.ea5228f2c8fa@nixpkgs.nixlore.dev>
References: <256285@nixpkgs.nixlore.dev> <256285.patch.ea5228f2c8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256285#discussion_r1331622842
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspelling/default.nix b/pkgs/development/libraries/libspelling/default.nix
> @@ -50,10 +51,13 @@ stdenv.mkDerivation {
> [...]
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {
>      description = "Spellcheck library for GTK 4";
>      homepage = "https://gitlab.gnome.org/chergert/libspelling";
>      license = licenses.lgpl21Plus;
> +    changelog = "https://gitlab.gnome.org/chergert/libspelling/-/raw/0.2.0/NEWS";

```suggestion
    changelog = "https://gitlab.gnome.org/chergert/libspelling/-/raw/${version}/NEWS";
```
