From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-manager: 3.1.0 -> 3.2.0
Date: Fri, 23 Apr 2021 03:41:15 +0000
Message-ID: <120279.rc618917605@nixpkgs.nixlore.dev>
In-Reply-To: <120279.patch.37bf7afca9c1@nixpkgs.nixlore.dev>
References: <120279@nixpkgs.nixlore.dev> <120279.patch.37bf7afca9c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120279#discussion_r618917605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -11,11 +11,11 @@ with lib;
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "virt-manager";
> -  version = "3.1.0";
> +  version = "3.2.0";
>  
>    src = fetchurl {
>      url = "http://virt-manager.org/download/sources/virt-manager/${pname}-${version}.tar.gz";

```suggestion
    url = "https://releases.pagure.org/virt-manager/${pname}-${version}.tar.gz";
```
