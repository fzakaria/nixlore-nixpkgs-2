From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav-configurator: init at 3.0.2
Date: Thu, 25 Nov 2021 14:51:57 +0000
Message-ID: <147367.rc756956296@nixpkgs.nixlore.dev>
In-Reply-To: <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
References: <147367@nixpkgs.nixlore.dev> <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147367#discussion_r756956296
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
> @@ -0,0 +1,54 @@
> +{lib, stdenv, fetchurl, makeDesktopItem, nwjs, wrapGAppsHook, gsettings-desktop-schemas, gtk3 }:
> +
> +let

The let is not needed because the attribute set is a rec which means attributes can reference each other.
