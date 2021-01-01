From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: init at 1.8.11
Date: Fri, 01 Jan 2021 02:52:25 +0000
Message-ID: <108092.rc550722394@nixpkgs.nixlore.dev>
In-Reply-To: <108092.patch.c1f3e25adae2@nixpkgs.nixlore.dev>
References: <108092@nixpkgs.nixlore.dev> <108092.patch.c1f3e25adae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108092#discussion_r550722394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    outputHash = "0zikbakbr2fhyv4h4h52ajhznjka0hg6hiqfy1528a39i6psipn3";
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  inherit pname version src patches;
> +  name = "${pname}-${version}";

```suggestion
```

Done by mkDerivation.
