From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-valley: add desktop icon and change libGL to libglvnd
Date: Tue, 29 Mar 2022 23:53:54 +0000
Message-ID: <165743.rc837998646@nixpkgs.nixlore.dev>
In-Reply-To: <165743.patch.b7642726f983@nixpkgs.nixlore.dev>
References: <165743@nixpkgs.nixlore.dev> <165743.patch.b7642726f983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165743#discussion_r837998646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-valley/default.nix b/pkgs/applications/graphics/unigine-valley/default.nix
> @@ -1,115 +1,138 @@
> [...]
> -    };
> -  }
> +stdenv.mkDerivation rec {
> +  pname = "unigine-valley";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "http://assets.unigine.com/d/Unigine_Valley-${version}.run";

```suggestion
    url = "https://m11-assets.unigine.com/d/Unigine_Valley-${version}.run";
```
