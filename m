From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mc: help with discoverability
Date: Sat, 03 Sep 2022 08:12:57 +0000
Message-ID: <189474.rc962122037@nixpkgs.nixlore.dev>
In-Reply-To: <189474.patch.537c72cfd424@nixpkgs.nixlore.dev>
References: <189474@nixpkgs.nixlore.dev> <189474.patch.537c72cfd424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189474#discussion_r962122037
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
> @@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
>   '';
>  
>    meta = with lib; {
> -    description = "File Manager and User Shell for the GNU Project";
> +    description = "File Manager and User Shell for the GNU Project - midnight-commander";

Definitely good idea, but I'd prefer the description to be more human readable:
```suggestion
    description = "File Manager and User Shell for the GNU Project, known as Midnight Commander";
```
