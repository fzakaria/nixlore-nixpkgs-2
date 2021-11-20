From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at 1.3.0
Date: Sat, 20 Nov 2021 19:57:34 +0000
Message-ID: <146421.rc753708720@nixpkgs.nixlore.dev>
In-Reply-To: <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
References: <146421@nixpkgs.nixlore.dev> <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146421#discussion_r753708720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polar/default.nix b/pkgs/applications/blockchains/polar/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "polar";
> +  version = "1.3.0";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/jamaljsr/polar/releases/download/v${version}/${pname}-linux-amd64-v${version}.deb";

```suggestion
    url = "https://github.com/jamaljsr/polar/releases/download/v${version}/${pname}-linux-amd64-v${version}.deb";
```
