From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svp: init at 4.5.210-2
Date: Tue, 23 Jan 2024 09:24:38 +0000
Message-ID: <254332.rc1462968313@nixpkgs.nixlore.dev>
In-Reply-To: <254332.r1838258842@nixpkgs.nixlore.dev>
References: <254332@nixpkgs.nixlore.dev> <254332.r1838258842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254332#discussion_r1462968313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svp-bin/package.nix b/pkgs/by-name/sv/svp-bin/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  ];
> +
> +  svp-dist = stdenv.mkDerivation rec {
> +    pname = "svp-dist";
> +    version = "4.5.210-2";
> +    src = fetchurl {
> +      url = "https://www.svp-team.com/files/svp4-linux.${version}.tar.bz2";
> +      sha256 = "sha256-dY9uQ9jzTHiN2XSnOrXtHD11IIJW6t9BUzGGQFfZ+yg=";

```suggestion
      hash = "sha256-dY9uQ9jzTHiN2XSnOrXtHD11IIJW6t9BUzGGQFfZ+yg=";
```
