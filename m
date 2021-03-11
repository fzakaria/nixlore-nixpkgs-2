From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Thu, 11 Mar 2021 20:41:49 +0000
Message-ID: <115841.rc592707228@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r592707228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -1,4 +1,5 @@
>  { lib, stdenv, fetchurl, pkg-config, udev, dbus, perl, python3
> +, libusb1
>  , IOKit ? null }:

```suggestion
, IOKit }:
```
