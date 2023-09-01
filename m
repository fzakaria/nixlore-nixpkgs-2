From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Fri, 01 Sep 2023 12:06:04 +0000
Message-ID: <250435.rc1312943928@nixpkgs.nixlore.dev>
In-Reply-To: <250435.patch.4b919a5b8178@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.patch.4b919a5b8178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1312943928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -74,6 +75,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-j5J0u0zIjHY2kP5P8IzN2h+QQSCwsel/iTspad6V48s=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```
    # Could be removed on the next release, see:
    # https://github.com/gerbera/gerbera/pull/2840
    (fetchpatch {
```
