From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Fri, 22 Jul 2022 14:20:11 +0000
Message-ID: <182196.rc927701250@nixpkgs.nixlore.dev>
In-Reply-To: <182196.patch.b63d3e61dc0f@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.patch.b63d3e61dc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r927701250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +, openssl_1_1
> +, libX11
> +, libICE
> +, libSM
> +, icu
> +}:
> +stdenv.mkDerivation rec {

```suggestion
, stdenv
, fetchzip
, unzip
, autoPatchelfHook
, makeWrapper
, makeDesktopItem
, copyDesktopItems
, lttng-ust
, libkrb5
, zlib
, fontconfig
, openssl_1_1
, libX11
, libICE
, libSM
, icu
}:

stdenv.mkDerivation rec {
```
