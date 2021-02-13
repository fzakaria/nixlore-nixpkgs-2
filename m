From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-bridge: init at 1.8-795
Date: Sat, 13 Feb 2021 07:12:49 +0000
Message-ID: <112971.rc575632805@nixpkgs.nixlore.dev>
In-Reply-To: <112971.patch.c8f95fd174a4@nixpkgs.nixlore.dev>
References: <112971@nixpkgs.nixlore.dev> <112971.patch.c8f95fd174a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112971#discussion_r575632805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-bridge/default.nix b/pkgs/servers/roon-bridge/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, autoPatchelfHook
> +, fetchurl
> +, lib
> +, makeWrapper
> +, stdenv
> +, zlib
> +}: stdenv.mkDerivation rec {
> +  name = "roon-bridge";

```suggestion
  pname = "roon-bridge";
```
