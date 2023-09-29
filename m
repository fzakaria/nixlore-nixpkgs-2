From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-goblins: init at 0.11.0
Date: Fri, 29 Sep 2023 22:14:43 +0000
Message-ID: <258104.rc1341830160@nixpkgs.nixlore.dev>
In-Reply-To: <258104.patch.e8bb017e18f9@nixpkgs.nixlore.dev>
References: <258104@nixpkgs.nixlore.dev> <258104.patch.e8bb017e18f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258104#discussion_r1341830160
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "guile-goblins";
> +  version = "0.11.0";
> +
> +  src = fetchurl {
> +    url =
> +      "https://spritely.institute/files/releases/guile-goblins/guile-goblins-${version}.tar.gz";

```suggestion
    url = "https://spritely.institute/files/releases/guile-goblins/guile-goblins-${version}.tar.gz";
```

Still don't need that line break.
