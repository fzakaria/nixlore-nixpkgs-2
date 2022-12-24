From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdium: add support of wayland
Date: Sat, 24 Dec 2022 00:12:41 +0000
Message-ID: <207076.rc1056696125@nixpkgs.nixlore.dev>
In-Reply-To: <207076.patch.f3fbb7e5fcf0@nixpkgs.nixlore.dev>
References: <207076@nixpkgs.nixlore.dev> <207076.patch.f3fbb7e5fcf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207076#discussion_r1056696125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
> @@ -9,6 +9,9 @@ mkFranzDerivation rec {
>      sha256 = "sha256-lb3dvEaKgOnT5+YAJcYmro71soqkT/jpTjE0YMVMRUA=";
>    };
>  
> +  inherit enableWayland;
> +  inherit commandLineArgs;

```suggestion
  inherit enableWayland commandLineArgs;
```
