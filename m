From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Thu, 26 Oct 2023 09:50:28 +0000
Message-ID: <260580.rc1372895660@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1372895660
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,167 @@
> [...]
> -      stdenv.cc.cc
> -      systemd
> -      wayland
> -      zlib
> +      src = fetchurl {
> +        # Official link: https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
> +        url = "https://web.archive.org/web/20230906015353/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
> +        sha256 = "03h8k73b5lngpddkww8z8wdg1lrnn4rncwr9v69acsw1j1hplf30";

```suggestion
        hash = "sha256-YDh6YZCBa6aS2SlzZjOxNtPwGkcfcT5bu8/SssaZCA4=";
```
