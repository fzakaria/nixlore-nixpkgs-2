From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limitcpu: init at 2.7
Date: Sun, 26 Jun 2022 17:43:28 +0000
Message-ID: <176139.rc906851020@nixpkgs.nixlore.dev>
In-Reply-To: <176139.patch.44a2177997c0@nixpkgs.nixlore.dev>
References: <176139@nixpkgs.nixlore.dev> <176139.patch.44a2177997c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176139#discussion_r906851020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/limitcpu/default.nix b/pkgs/tools/misc/limitcpu/default.nix
> @@ -0,0 +1,27 @@
> +{lib, stdenv, fetchurl}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "limitcpu";
> +  version = "2.7";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/limitcpu/${pname}-${version}.tar.gz";

That link is not working anymore

```
       >
       > trying https://kent.dl.sourceforge.net/sourceforge/limitcpu/limitcpu-2.7.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   308    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0   154    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download limitcpu-2.7.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/bklgi1cqfdhxx8yp158v7zg1d7cm33j6-limitcpu-2.7.tar.gz.drv'.
```
