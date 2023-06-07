From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genesys: init at 1.0.7
Date: Wed, 07 Jun 2023 17:54:59 +0000
Message-ID: <236056.rc1221975551@nixpkgs.nixlore.dev>
In-Reply-To: <236056.patch.3d0614dda65a@nixpkgs.nixlore.dev>
References: <236056@nixpkgs.nixlore.dev> <236056.patch.3d0614dda65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236056#discussion_r1221975551
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/genesys/default.nix b/pkgs/applications/misc/genesys/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "genesys";
> +  version = "1.0.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mrlem/genesys/releases/download/v${version}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-I1lEVvwRiGf1f4zUtqKhSb+it/nC8WAmw5S6edquOj8=";

```suggestion
    hash = "sha256-I1lEVvwRiGf1f4zUtqKhSb+it/nC8WAmw5S6edquOj8=";
```
