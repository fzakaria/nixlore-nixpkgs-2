From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gencfsm: 1.8.19 -> 1.9
Date: Wed, 12 May 2021 11:48:59 +0000
Message-ID: <122698.rc630968361@nixpkgs.nixlore.dev>
In-Reply-To: <122698.patch.c818dec738ba@nixpkgs.nixlore.dev>
References: <122698@nixpkgs.nixlore.dev> <122698.patch.c818dec738ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122698#discussion_r630968361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gencfsm/default.nix b/pkgs/tools/security/gencfsm/default.nix
> @@ -1,21 +1,22 @@
> [...]
> -  version = "1.8.19";
> +  version = "1.9";
>    pname = "gnome-encfs-manager";
>  
>    src = fetchurl {
> -    url = "https://launchpad.net/gencfsm/trunk/1.8/+download/gnome-encfs-manager_${version}.tar.xz";
> -    sha256 = "1h6x8dyp1fvxvr8fwki98ppf4sa20qf7g59jc9797b2vrgm60h1i";
> +    url = "https://launchpad.net/gencfsm/trunk/1.9/+download/gnome-encfs-manager_${version}.tar.xz";

```suggestion
    url = "https://launchpad.net/gencfsm/trunk/{lib.versions.major}.{lib.versions.minor}/+download/gnome-encfs-manager_${version}.tar.xz";
```
