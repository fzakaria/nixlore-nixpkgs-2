From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hackgen-font: init at 2.7.1
Date: Sat, 22 Oct 2022 03:59:11 +0000
Message-ID: <196848.rc1002324066@nixpkgs.nixlore.dev>
In-Reply-To: <196848.patch.d7ce65a977a0@nixpkgs.nixlore.dev>
References: <196848@nixpkgs.nixlore.dev> <196848.patch.d7ce65a977a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196848#discussion_r1002324066
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/hackgen/default.nix b/pkgs/data/fonts/hackgen/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  fetchzip,
> +}: let
> +  version = "2.7.1";
> +in
> +  fetchzip {
> +    name = "hackgen-font-${version}";

Now the fetchers support pname-version.

```suggestion
    pname = "hackgen-font";
    version = "2.7.1";
```
