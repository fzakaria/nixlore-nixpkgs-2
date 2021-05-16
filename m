From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.sip: rename to sip_4, pythonPackages.sip_5: rename to sip
Date: Sun, 16 May 2021 15:00:24 +0000
Message-ID: <121588.rc633100929@nixpkgs.nixlore.dev>
In-Reply-To: <121588.patch.08a26e45796e@nixpkgs.nixlore.dev>
References: <121588@nixpkgs.nixlore.dev> <121588.patch.08a26e45796e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121588#discussion_r633100929
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -19,7 +19,7 @@ let
>      urllib3
>      pygments
>      pyqt5
> -    sip
> +    sip_4

What about setting this in `all-packages.nix`?
