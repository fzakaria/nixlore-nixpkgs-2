From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Xfce 4.18
Date: Sat, 17 Dec 2022 14:34:35 +0000
Message-ID: <206282.rc1051410610@nixpkgs.nixlore.dev>
In-Reply-To: <206282.patch.1b845e3e84c7@nixpkgs.nixlore.dev>
References: <206282@nixpkgs.nixlore.dev> <206282.patch.1b845e3e84c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206282#discussion_r1051410610
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
> @@ -44,9 +44,9 @@ let unwrapped = mkXfceDerivation {
>      xfconf
>    ];
>  
> -  patches = [
> -    ./thunarx_plugins_directory.patch

Can we remove this [patch](https://github.com/NixOS/nixpkgs/blob/d46fa9eb57272b1eb58646ea5075c45203a18c7f/pkgs/desktops/xfce/core/thunar/thunarx_plugins_directory.patch) now?
