From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Wed, 21 Jul 2021 23:21:53 +0000
Message-ID: <127389.rc674406967@nixpkgs.nixlore.dev>
In-Reply-To: <127389.patch.dfb61172152f@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev> <127389.patch.dfb61172152f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#discussion_r674406967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/ksystemstats.nix b/pkgs/desktops/plasma-5/ksystemstats.nix
> @@ -0,0 +1,12 @@
> +{
> +  mkDerivation, lib,
> +  extra-cmake-modules,
> +  libksysguard, libnl, lm_sensors, networkmanager-qt
> +}:

```suggestion
{ mkDerivation, lib
, extra-cmake-modules
, libksysguard, libnl, lm_sensors, networkmanager-qt
}:
```
