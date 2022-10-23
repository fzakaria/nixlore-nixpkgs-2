From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evolution-data-server: add darwin support
Date: Sun, 23 Oct 2022 18:40:41 +0000
Message-ID: <196577.rc1002751589@nixpkgs.nixlore.dev>
In-Reply-To: <196577.patch.079a950f524d@nixpkgs.nixlore.dev>
References: <196577@nixpkgs.nixlore.dev> <196577.patch.079a950f524d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196577#discussion_r1002751589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnome-online-accounts/default.nix b/pkgs/development/libraries/gnome-online-accounts/default.nix
> @@ -8,6 +8,7 @@
>  , ninja
>  , libxslt
>  , gtk3
> +, enableBackend ? lib.meta.availableOn stdenv.hostPlatform webkitgtk_4_1 && !webkitgtk_4_1.meta.broken

```suggestion
, enableBackend ? lib.meta.availableOn stdenv.hostPlatform webkitgtk_4_1
```
