From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unetbootin: 681 -> 702
Date: Mon, 05 Jul 2021 17:00:46 +0000
Message-ID: <129306.rc664054074@nixpkgs.nixlore.dev>
In-Reply-To: <129306.patch.7542395c3e9e@nixpkgs.nixlore.dev>
References: <129306@nixpkgs.nixlore.dev> <129306.patch.7542395c3e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129306#discussion_r664054074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/unetbootin/default.nix b/pkgs/tools/cd-dvd/unetbootin/default.nix
> @@ -50,18 +66,19 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
>    meta = with lib; {
> -    homepage    = "http://unetbootin.sourceforge.net/";
>      description = "A tool to create bootable live USB drives from ISO images";
> -    license     = licenses.gpl2Plus;
> -    platforms   = platforms.linux;
> +    homepage = "http://unetbootin.github.io/";

```suggestion
    homepage = "https://unetbootin.github.io/";
```
