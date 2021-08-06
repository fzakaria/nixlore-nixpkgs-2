From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bochs: 2.6.11 -> 2.7
Date: Fri, 06 Aug 2021 07:33:37 +0000
Message-ID: <132848.rc684015032@nixpkgs.nixlore.dev>
In-Reply-To: <132848.patch.f32debed564e@nixpkgs.nixlore.dev>
References: <132848@nixpkgs.nixlore.dev> <132848.patch.f32debed564e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132848#discussion_r684015032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
> @@ -20,22 +20,13 @@
> [...]
>    pname = "bochs";
> -  version = "2.6.11";
> +  version = "2.7";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/project/bochs/bochs/${version}/${pname}-${version}.tar.gz";
> -    sha256 = "0ql8q6y1k356li1g9gbvl21448mlxphxxi6kjb2b3pxvzd0pp2b3";
> +    url = "mirror://sourceforge/project/${pname}/${pname}/${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/project/bochs/bochs/${version}/bochs-${version}.tar.gz";
```
