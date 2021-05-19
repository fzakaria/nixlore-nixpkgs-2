From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: mark broken for aarch64
Date: Wed, 19 May 2021 16:57:19 +0000
Message-ID: <123651.rc635424742@nixpkgs.nixlore.dev>
In-Reply-To: <123651.patch.c12651618ea3@nixpkgs.nixlore.dev>
References: <123651@nixpkgs.nixlore.dev> <123651.patch.c12651618ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123651#discussion_r635424742
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/tomaspinho/rtl8821ce";
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
> +    broken = stdenv.hostPlatform.isAarch64;

```suggestion
    broken = stdenv.isAarch64;
```
