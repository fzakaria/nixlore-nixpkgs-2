From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtw89: init at 2021-07-03
Date: Wed, 07 Jul 2021 00:33:57 +0000
Message-ID: <129325.rc664958807@nixpkgs.nixlore.dev>
In-Reply-To: <129325.patch.45a7eb9f2585@nixpkgs.nixlore.dev>
References: <129325@nixpkgs.nixlore.dev> <129325.patch.45a7eb9f2585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129325#discussion_r664958807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtw89/default.nix b/pkgs/os-specific/linux/rtw89/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, lib, fetchFromGitHub, kernel }:
> +
> +let
> +  modDestDir =
> +    "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wireless/realtek/rtw89";

```suggestion
  modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wireless/realtek/rtw89";
```
