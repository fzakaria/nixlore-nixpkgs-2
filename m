From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.13.93 -> 2.13.94
Date: Thu, 08 Jul 2021 22:45:02 +0000
Message-ID: <129675.rc666563127@nixpkgs.nixlore.dev>
In-Reply-To: <129675.patch.824c83d7cee7@nixpkgs.nixlore.dev>
References: <129675@nixpkgs.nixlore.dev> <129675.patch.824c83d7cee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129675#discussion_r666563127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -15,21 +15,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fontconfig";
> -  version = "2.13.93";
> +  version = "2.13.94";
>  
>    src = fetchurl {
>      url = "http://fontconfig.org/release/${pname}-${version}.tar.xz";

```suggestion
    url = "https://fontconfig.org/release/${pname}-${version}.tar.xz";
```

or the final redirect which would be ``https://www.freedesktop.org/software/fontconfig/release/``.
