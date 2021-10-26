From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binance: init at 1.25.0
Date: Tue, 26 Oct 2021 20:49:23 +0000
Message-ID: <142620.rc736907997@nixpkgs.nixlore.dev>
In-Reply-To: <142620.patch.59379d780e99@nixpkgs.nixlore.dev>
References: <142620@nixpkgs.nixlore.dev> <142620.patch.59379d780e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142620#discussion_r736907997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/binance/default.nix b/pkgs/applications/misc/binance/default.nix
> @@ -0,0 +1,58 @@
> +{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, makeWrapper, electron_12,
> +alsa-lib, gtk3, libxshmfence, mesa, nss, popt }:

```suggestion
{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, makeWrapper, electron
, alsa-lib, gtk3, libxshmfence, mesa, nss, popt
}:
```
