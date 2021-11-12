From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: patch GTK issue
Date: Fri, 12 Nov 2021 16:06:27 +0000
Message-ID: <145619.rc748407195@nixpkgs.nixlore.dev>
In-Reply-To: <145619.patch.1c6329c2ef46@nixpkgs.nixlore.dev>
References: <145619@nixpkgs.nixlore.dev> <145619.patch.1c6329c2ef46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145619#discussion_r748407195
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -38,6 +39,11 @@ stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        inherit flatpak;
>      })
> +    # Won't be needed next stable version. Fix for https://github.com/flatpak/xdg-desktop-portal/issues/636

```suggestion
    # Fixes the issue in https://github.com/flatpak/xdg-desktop-portal/issues/636
    # Remove it when the stable release arrives
```
