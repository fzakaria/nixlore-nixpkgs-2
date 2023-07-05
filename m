From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {anytype-legacy,anytype}: 0.31.0 -> 0.32.0
Date: Wed, 05 Jul 2023 22:35:43 +0000
Message-ID: <237955.rc1253721438@nixpkgs.nixlore.dev>
In-Reply-To: <237955.patch.effe56c20c88@nixpkgs.nixlore.dev>
References: <237955@nixpkgs.nixlore.dev> <237955.patch.effe56c20c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237955#discussion_r1253721438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
> @@ -2,13 +2,11 @@
> [...]
>    src = fetchurl {
> -    url = "https://at9412003.fra1.digitaloceanspaces.com/Anytype-${version}.AppImage";
> +    url = "https://anytype-release.fra1.digitaloceanspaces.com/Anytype-${version}.AppImage";
>      name = "Anytype-${version}.AppImage";
> -    sha256 = "sha256-s8al0R9G478A+PymQcdcdRpw6tpKkG+WIZsXZYEvf/o=";
> +    sha256 = "sha256-OzYSDYh/bGrwacajtA3+GHZczMYsF3y8cQEPTeoyplM=";
>    };
>    appimageContents = appimageTools.extractType2 { inherit name src; };

```suggestion
  appimageContents = appimageTools.extractType2 { inherit pname src; };
```
