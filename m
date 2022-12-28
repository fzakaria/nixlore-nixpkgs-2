From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk_11_0.libpm: init
Date: Wed, 28 Dec 2022 12:05:00 +0000
Message-ID: <207512.rc1058300469@nixpkgs.nixlore.dev>
In-Reply-To: <207512.patch.846e4de6e8b5@nixpkgs.nixlore.dev>
References: <207512@nixpkgs.nixlore.dev> <207512.patch.846e4de6e8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207512#discussion_r1058300469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/libpm.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/libpm.nix
> @@ -0,0 +1,23 @@
> +{ stdenvNoCC, buildPackages, MacOSX-SDK }:
> +
> +let self = stdenvNoCC.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
