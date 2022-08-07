From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netease-cloud-music-gtk: 1.2.2 -> 2.0.1
Date: Sun, 07 Aug 2022 13:14:00 +0000
Message-ID: <185504.rc939666271@nixpkgs.nixlore.dev>
In-Reply-To: <185504.patch.272ac2866315@nixpkgs.nixlore.dev>
References: <185504@nixpkgs.nixlore.dev> <185504.patch.272ac2866315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185504#discussion_r939666271
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
> @@ -46,15 +63,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  postPatch = ''
> -    install -D netease-cloud-music-gtk.desktop $out/share/applications/netease-cloud-music-gtk.desktop
> -    install -D icons/netease-cloud-music-gtk.svg $out/share/icons/hicolor/scalable/apps/netease-cloud-music-gtk.svg
> -  '';
> -
>    meta = with lib; {
>      description = "netease-cloud-music-gtk is a Rust + GTK based netease cloud music player";

```suggestion
    description = "A Rust + GTK based netease cloud music player";
```
