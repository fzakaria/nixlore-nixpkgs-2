From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xschem and gaw
Date: Sat, 12 Mar 2022 16:28:21 +0000
Message-ID: <163849.rc825321988@nixpkgs.nixlore.dev>
In-Reply-To: <163849.patch.5d702c6b2344@nixpkgs.nixlore.dev>
References: <163849@nixpkgs.nixlore.dev> <163849.patch.5d702c6b2344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163849#discussion_r825321988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/gaw/default.nix b/pkgs/applications/science/electronics/gaw/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "gaw";
> +  version = "20200922";
> +
> +  src = fetchurl {
> +    url = "http://download.tuxfamily.org/gaw/download/${pname}3-${version}.tar.gz";

```suggestion
    url = "https://download.tuxfamily.org/gaw/download/gaw3-${version}.tar.gz";
```
