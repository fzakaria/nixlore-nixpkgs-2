From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx: remove version 4
Date: Sun, 12 Mar 2023 23:58:59 +0000
Message-ID: <220776.rc1133346178@nixpkgs.nixlore.dev>
In-Reply-To: <220776.patch.6d951523ad42@nixpkgs.nixlore.dev>
References: <220776@nixpkgs.nixlore.dev> <220776.patch.6d951523ad42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220776#discussion_r1133346178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
>      vte
>      m17n_lib
>  
> -    fcitx
> +    fcitx5 fcitx5-gtk

```suggestion
    fcitx5
    fcitx5-gtk
```
