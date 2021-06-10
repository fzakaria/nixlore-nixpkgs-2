From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] whitesur-icon-theme: init at 2021-05-20
Date: Thu, 10 Jun 2021 18:40:51 +0000
Message-ID: <126491.rc649434134@nixpkgs.nixlore.dev>
In-Reply-To: <126491.patch.f976ba7bd08b@nixpkgs.nixlore.dev>
References: <126491@nixpkgs.nixlore.dev> <126491.patch.f976ba7bd08b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126491#discussion_r649434134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -0,0 +1,73 @@
> +{ lib
> +  , stdenvNoCC
> +  , fetchFromGitHub
> +  , gtk3
> +  , gnome
> +  , gnome-icon-theme
> +  , hicolor-icon-theme
> +}:

```suggestion
{ lib
, stdenvNoCC
, fetchFromGitHub
, gtk3
, gnome
, gnome-icon-theme
, hicolor-icon-theme
}:
```
