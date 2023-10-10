From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gama: 2.25 -> 2.26
Date: Tue, 10 Oct 2023 04:30:49 +0000
Message-ID: <260122.rc1351408285@nixpkgs.nixlore.dev>
In-Reply-To: <260122.patch.cc7d88f247f1@nixpkgs.nixlore.dev>
References: <260122@nixpkgs.nixlore.dev> <260122.patch.cc7d88f247f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260122#discussion_r1351408285
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/geometry/gama/default.nix b/pkgs/applications/science/geometry/gama/default.nix
> @@ -1,11 +1,11 @@
> [...]
>    pname = "gama";
> -  version = "2.25";
> +  version = "2.26";
>  
>    src = fetchurl {
>      url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-1j4fsPQEaftqmrdk6ZPWKSl7ywA/UPN8bdddGVlPxDQ=";
> +    sha256 = "sha256-8zKPPpbp66tD2zMmcv2H5xeCSdDhUk0uYPhqwpGqx9Y=";

non-blocking
```suggestion
    hash = "sha256-8zKPPpbp66tD2zMmcv2H5xeCSdDhUk0uYPhqwpGqx9Y=";
```
