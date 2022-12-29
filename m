From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: 5.4.4 -> 5.5.1
Date: Thu, 29 Dec 2022 14:59:24 +0000
Message-ID: <207907.rc1058999408@nixpkgs.nixlore.dev>
In-Reply-To: <207907.patch.f73879752ec3@nixpkgs.nixlore.dev>
References: <207907@nixpkgs.nixlore.dev> <207907.patch.f73879752ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207907#discussion_r1058999408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keystore-explorer/default.nix b/pkgs/applications/misc/keystore-explorer/default.nix
> @@ -1,13 +1,14 @@
> [...]
>  stdenv.mkDerivation rec {
> -  version = "5.4.4";
> +  version = "5.5.1";
>    pname = "keystore-explorer";
>    src = fetchzip {
> -    url = "https://github.com/kaikramer/keystore-explorer/releases/download/v${version}/kse-544.zip";
> -    sha256 = "01kpa8g6p6vcqq9y70w5bm8jbw4kp55pbywj2zrhgjibrhgjqi0b";
> +    url = "https://github.com/kaikramer/keystore-explorer/releases/download/v${version}/kse-551.zip";

```suggestion
    url = "https://github.com/kaikramer/keystore-explorer/releases/download/v${version}/kse-${lib.replaceString ["."] [""] version}.zip";
```
