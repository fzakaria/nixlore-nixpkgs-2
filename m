From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc: replace name with pname&version
Date: Thu, 12 Aug 2021 21:33:01 +0000
Message-ID: <133674.rc688099796@nixpkgs.nixlore.dev>
In-Reply-To: <133674.patch.5937fc0f8c4c@nixpkgs.nixlore.dev>
References: <133674@nixpkgs.nixlore.dev> <133674.patch.5937fc0f8c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133674#discussion_r688099796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/fakenes/default.nix b/pkgs/misc/emulators/fakenes/default.nix
> @@ -2,7 +2,9 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  name = "fakenes-0.5.9b3";
> +  pname = "fakenes";
> +  version = "0.5.9b3";
> +
>    src = fetchurl {
>      url = "mirror://sourceforge/fakenes/fakenes-0.5.9-beta3.tar.gz";

```suggestion
  version = "0.5.9-beta3";

  src = fetchurl {
    url = "mirror://sourceforge/fakenes/fakenes-${version}.tar.gz";
```
