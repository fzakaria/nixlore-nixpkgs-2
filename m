From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanagerapplet: 1.18.0 -> 1.20.0
Date: Sun, 14 Mar 2021 01:40:36 +0000
Message-ID: <115415.rc593825983@nixpkgs.nixlore.dev>
In-Reply-To: <115415.rc593825615@nixpkgs.nixlore.dev>
References: <115415@nixpkgs.nixlore.dev> <115415.rc593825615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115415#discussion_r593825983
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/applet/default.nix b/pkgs/tools/networking/network-manager/applet/default.nix
> @@ -21,16 +20,15 @@
>  , python3
>  , gtk3
>  , libappindicator-gtk3
> -, glib

So, it should have it listed in `buildInputs` as well, then?
