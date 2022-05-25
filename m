From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscord-installer: 1.0.0-beta -> 1.1.1
Date: Wed, 25 May 2022 21:30:43 +0000
Message-ID: <153681.rc882131863@nixpkgs.nixlore.dev>
In-Reply-To: <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
References: <153681@nixpkgs.nixlore.dev> <153681.patch.1bb6c04ea225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153681#discussion_r882131863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscord-installer/default.nix b/pkgs/tools/misc/betterdiscord-installer/default.nix
> @@ -1,12 +1,12 @@
>  { appimageTools, lib, fetchurl }:
>  let
>    pname = "betterdiscord-installer";
> -  version = "1.0.0-beta";
> +  version = "1.1.1";
>    name = "${pname}-${version}";

```suggestion
```
All app image tools now support pname+version.
