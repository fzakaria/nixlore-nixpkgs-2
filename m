From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: fix build & rename to rtw88
Date: Sat, 27 Mar 2021 00:08:42 +0000
Message-ID: <116292.rc602638721@nixpkgs.nixlore.dev>
In-Reply-To: <116292.patch.5a40af2df256@nixpkgs.nixlore.dev>
References: <116292@nixpkgs.nixlore.dev> <116292.patch.5a40af2df256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116292#discussion_r602638721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/rtw88-firmware/default.nix b/pkgs/os-specific/linux/firmware/rtw88-firmware/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, linuxPackages }:
> +
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
