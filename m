From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwm: 44.0.0-beta1 -> 44.3.0; enable updater
Date: Sat, 24 Jun 2023 22:24:56 +0000
Message-ID: <239625.rc1240958067@nixpkgs.nixlore.dev>
In-Reply-To: <239625.patch.ef458de8571e@nixpkgs.nixlore.dev>
References: <239625@nixpkgs.nixlore.dev> <239625.patch.ef458de8571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239625#discussion_r1240958067
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/paperwm/default.nix b/pkgs/desktops/gnome/extensions/paperwm/default.nix
> @@ -1,17 +1,18 @@
> [...]
> +  version = "44.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "paperwm";
>      repo = "PaperWM";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-YRIaSD22bvzXo/wla178GeXIhvIwW6xLacjAQDC2P40=";
> +    sha256 = "zVxsfoIMTBhd2eXI+mP3FWe68UGiCIh+5RsXBKk16jE=";

```suggestion
    hash = "sha256-zVxsfoIMTBhd2eXI+mP3FWe68UGiCIh+5RsXBKk16jE=";
```
