From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: init at 8.3.42
Date: Wed, 24 Apr 2024 21:33:41 +0000
Message-ID: <248403.rc1578544795@nixpkgs.nixlore.dev>
In-Reply-To: <248403.patch.594f743d981b@nixpkgs.nixlore.dev>
References: <248403@nixpkgs.nixlore.dev> <248403.patch.594f743d981b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248403#discussion_r1578544795
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fflogs/package.nix b/pkgs/by-name/ff/fflogs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +let
> +  pname = "fflogs";
> +  version = "8.3.42";
> +  src = fetchurl {
> +    url = "https://github.com/RPGLogs/Uploaders-fflogs/releases/download/v${version}/fflogs-v${version}.AppImage";
> +    sha256 = "08mkixjpppijssmg63l542xhmxyr7xs9z1v9qfjda7cfqgah5kh5";

please use the SRI hash format

```suggestion
    hash = "sha256-...";
```
