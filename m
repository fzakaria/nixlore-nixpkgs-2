From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mat2: Init at 0.12.0
Date: Mon, 08 Feb 2021 19:32:04 +0000
Message-ID: <112413.rc572313412@nixpkgs.nixlore.dev>
In-Reply-To: <112413.patch.14834cab2580@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev> <112413.patch.14834cab2580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413#discussion_r572313412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "mat2";
> +  version = "0.12.0";
> +
> +  # TODO: Verify upstream's signature, to ensure maintainers get an authentic
> +  #  archive when importing a new version and setting its hash.
> +  # #43233 mentions adding support in Nix's tooling, but nothing seems to exist.
> +  srcs = fetchurl {
> +    url = "${meta.homepage}/-/archive/${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://0xacab.org/jvoisin/mat2/-/archive/${version}/${pname}-${version}.tar.gz";
```
