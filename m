From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Fri, 16 Dec 2022 21:50:06 +0000
Message-ID: <205364.rc1051189695@nixpkgs.nixlore.dev>
In-Reply-To: <205364.patch.a46dffd91284@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.patch.a46dffd91284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1051189695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -4,64 +4,81 @@
> [...]
>  stdenvNoCC.mkDerivation rec {
>    pname = "catppuccin-gtk";
> -  version = "0.2.7";
> +  version = "0.4.0";
>  
>    src = fetchFromGitHub {
>      repo = "gtk";
>      owner = "catppuccin";

```suggestion
    owner = "catppuccin";
    repo = "gtk";
```
