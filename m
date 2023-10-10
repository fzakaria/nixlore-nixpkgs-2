From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.3.20 -> 1.4.2
Date: Tue, 10 Oct 2023 04:25:20 +0000
Message-ID: <260120.rc1351389132@nixpkgs.nixlore.dev>
In-Reply-To: <260120.patch.529c13b684d1@nixpkgs.nixlore.dev>
References: <260120@nixpkgs.nixlore.dev> <260120.patch.529c13b684d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260120#discussion_r1351389132
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetds/default.nix b/pkgs/development/libraries/freetds/default.nix
> @@ -8,11 +8,11 @@ assert odbcSupport -> unixODBC != null;
> [...]
>    pname = "freetds";
> -  version = "1.3.20";
> +  version = "1.4.2";
>  
>    src = fetchurl {
>      url    = "https://www.freetds.org/files/stable/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-IK4R87gG5PvA+gtZMftHO7V0i+6dSH9qoSiFCDV4pe0=";
> +    sha256 = "sha256-is0TOZicZHCYA+In0ggretJkvmauvU26LGmnaKy4ZxM=";

non-blocking:
```suggestion
    hash = "sha256-is0TOZicZHCYA+In0ggretJkvmauvU26LGmnaKy4ZxM=";
```
