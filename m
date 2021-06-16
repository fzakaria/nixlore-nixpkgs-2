From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwloc: 2.4.1 -> 2.5.0
Date: Wed, 16 Jun 2021 15:50:03 +0000
Message-ID: <127077.rc652822882@nixpkgs.nixlore.dev>
In-Reply-To: <127077.patch.c37549677265@nixpkgs.nixlore.dev>
References: <127077@nixpkgs.nixlore.dev> <127077.patch.c37549677265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127077#discussion_r652822882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hwloc/default.nix b/pkgs/development/libraries/hwloc/default.nix
> @@ -7,16 +7,16 @@ assert x11Support -> libX11 != null && cairo != null;
>  with lib;
>  
>  let
> -  version = "2.4.1";
> +  version = "2.5.0";
>    versmm = versions.major version + "." + versions.minor version;

```suggestion
```
