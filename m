From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 8.1.4 -> 9.4.0
Date: Tue, 16 Nov 2021 18:15:57 +0000
Message-ID: <116220.rc750542532@nixpkgs.nixlore.dev>
In-Reply-To: <116220.patch.597ab41436bd@nixpkgs.nixlore.dev>
References: <116220@nixpkgs.nixlore.dev> <116220.patch.597ab41436bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116220#discussion_r750542532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
> @@ -1,15 +1,19 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchurl
> +, pkg-config
> +, udev
> +, runtimeShellPackage
> +, runtimeShell
> +, nixosTests }:

```suggestion
, nixosTests
}:
```
