From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gometer: init at 5.2.0
Date: Mon, 22 Nov 2021 15:08:13 +0000
Message-ID: <145540.rc754367341@nixpkgs.nixlore.dev>
In-Reply-To: <145540.patch.97e38be9f68e@nixpkgs.nixlore.dev>
References: <145540@nixpkgs.nixlore.dev> <145540.patch.97e38be9f68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145540#discussion_r754367341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gometer/default.nix b/pkgs/applications/misc/gometer/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchurl, rpmextract, wrapGAppsHook, nwjs }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gometer";
> +  version = "5.2.0";
> +
> +  src = fetchurl {
> +    url = "https://golance.com/api/v1/tracker/download/linux/64/rpm";

```suggestion
    url = "https://gometer-prod-new-apps.s3-accelerate.amazonaws.com/${version}/goMeter-linux64.rpm";
```
