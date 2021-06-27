From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant: allow disabling pcsclite dependency
Date: Sun, 27 Jun 2021 15:45:16 +0000
Message-ID: <128182.rc659340382@nixpkgs.nixlore.dev>
In-Reply-To: <128182.patch.11c36ec0c6c8@nixpkgs.nixlore.dev>
References: <128182@nixpkgs.nixlore.dev> <128182.patch.11c36ec0c6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128182#discussion_r659340382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -1,5 +1,8 @@
>  { lib, stdenv, fetchurl, fetchpatch, openssl, pkg-config, libnl
> -, dbus, readline ? null, pcsclite ? null
> +
> +, withDbus ? true, dbus
> +, withReadline ? true, readline
> +, withPcsclite ? true, pcsclite
>  
>  , readOnlyModeSSIDs ? false

```suggestion
, withDbus ? true, dbus
, withReadline ? true, readline
, withPcsclite ? true, pcsclite
, readOnlyModeSSIDs ? false
```
