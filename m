From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Tue, 28 Sep 2021 09:04:35 +0000
Message-ID: <139144.rc717375952@nixpkgs.nixlore.dev>
In-Reply-To: <139144.patch.c037929980ec@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.patch.c037929980ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r717375952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -86,27 +83,25 @@ stdenv.mkDerivation rec {
>      python3
>      sassc
>      gi-docgen
> +    libxml2 # for xmllint

Should we make an extra output for xmllint?
