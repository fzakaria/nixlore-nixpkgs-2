From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.68.0.100 -> 8.69.0.77
Date: Fri, 19 Mar 2021 22:49:27 +0000
Message-ID: <116984.rc598011167@nixpkgs.nixlore.dev>
In-Reply-To: <116984.patch.53e6605693f7@nixpkgs.nixlore.dev>
References: <116984@nixpkgs.nixlore.dev> <116984.patch.53e6605693f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116984#discussion_r598011167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -42,6 +42,10 @@ let
>      systemd
>      libv4l
>  
> +    libdrm
> +    mesa
> +    libxkbcommon
> +
>      xorg.libxkbfile

```suggestion
    libv4l
    libdrm
    mesa
    libxkbcommon
    xorg.libxkbfile
```
