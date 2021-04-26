From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Mon, 26 Apr 2021 09:49:16 +0000
Message-ID: <106465.rc620142070@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.12368c04d121@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.12368c04d121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r620142070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc-scripts/default.nix b/pkgs/tools/networking/vpnc-scripts/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, nettools, gawk, openresolv, coreutils, gnugrep
> +} :
> +
> +let
> +  os = if stdenv.isDarwin then "Darwin" else "Linux";
> +
> +in stdenv.mkDerivation {
> +  name = "vpnc-scripts-c0122e891f7";

```suggestion
  pname = "vpnc-scripts";
  version = "unstable-2020-02-21";
```
