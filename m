From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix symlink unpacking issues on larger zips
Date: Fri, 15 Jul 2022 14:16:33 +0000
Message-ID: <181574.rc922210452@nixpkgs.nixlore.dev>
In-Reply-To: <181574.patch.41bf342f0ae0@nixpkgs.nixlore.dev>
References: <181574@nixpkgs.nixlore.dev> <181574.patch.41bf342f0ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181574#discussion_r922210452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
> @@ -42,6 +42,11 @@ stdenv.mkDerivation rec {
>        name = "CVE-2019-13232-3.patch";
>        sha256 = "1jvs7dkdqs97qnsqc6hk088alhv8j4c638k65dbib9chh40jd7pf";
>      })
> +    (fetchurl {
> +      url = "https://sources.debian.org/data/main/u/unzip/6.0-26/debian/patches/06-initialize-the-symlink-flag.patch";
> +      name = "06-initialize-the-symlink-flag.patch";

```suggestion
```
that is the default if no name is supplied
