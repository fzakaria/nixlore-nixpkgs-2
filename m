From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teensy-loader-cli: 2.1+unstable=2021-04-10 -> 2.2
Date: Tue, 08 Nov 2022 12:42:08 +0000
Message-ID: <198461.rc1016584176@nixpkgs.nixlore.dev>
In-Reply-To: <198461.patch.dd9e76c1af4e@nixpkgs.nixlore.dev>
References: <198461@nixpkgs.nixlore.dev> <198461.patch.dd9e76c1af4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198461#discussion_r1016584176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/teensy-loader-cli/default.nix b/pkgs/development/embedded/teensy-loader-cli/default.nix
> @@ -6,15 +6,15 @@
>  , libusb-compat-0_1
>  }:
>  
> -stdenv.mkDerivation rec {
> + stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenv.mkDerivation {
```
we don't need to use finalAttrs here
