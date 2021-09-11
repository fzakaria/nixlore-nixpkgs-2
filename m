From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sat, 11 Sep 2021 15:00:56 +0000
Message-ID: <136893.rc706623233@nixpkgs.nixlore.dev>
In-Reply-To: <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev> <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#discussion_r706623233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15965,8 +15965,8 @@ with pkgs;
>      dbus = dbus.override { systemd = null; };
>    });
>  
> -  glibmm = callPackage ../development/libraries/glibmm { };
> -
> +  glibmm = glibmm_2_4;
> +  glibmm_2_4 = callPackage ../development/libraries/glibmm/2.4.nix { };

```suggestion
  glibmm = callPackage ../development/libraries/glibmm/2.4.nix { };
```
