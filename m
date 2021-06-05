From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box2d: fix hash
Date: Sat, 05 Jun 2021 23:26:21 +0000
Message-ID: <125310.rc646048036@nixpkgs.nixlore.dev>
In-Reply-To: <125310.patch.8fc57b063212@nixpkgs.nixlore.dev>
References: <125310@nixpkgs.nixlore.dev> <125310.patch.8fc57b063212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125310#discussion_r646048036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/box2d/default.nix b/pkgs/development/libraries/box2d/default.nix
> @@ -7,10 +7,10 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://github.com/erincatto/Box2D/archive/v${version}.tar.gz";

```suggestion
    url = "https://github.com/erincatto/box2d/archive/v${version}.tar.gz";
```

the repo renamed.
