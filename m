From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/disnix nixos/dysnomia: drop modules
Date: Mon, 25 Jan 2021 20:27:35 +0000
Message-ID: <110799.rc564021123@nixpkgs.nixlore.dev>
In-Reply-To: <110799.patch.a3f4db867900@nixpkgs.nixlore.dev>
References: <110799@nixpkgs.nixlore.dev> <110799.patch.a3f4db867900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110799#discussion_r564021123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -387,7 +387,7 @@ in
>        utmp = 29;
>        # ddclient = 30; # converted to DynamicUser = true
>        davfs2 = 31;
> -      disnix = 33;
> +      #disnix = 33;

```suggestion
      #disnix = 33; # module removed
```
