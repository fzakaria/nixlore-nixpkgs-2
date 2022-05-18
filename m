From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.5.0 -> 3.5.1
Date: Wed, 18 May 2022 14:34:46 +0000
Message-ID: <173419.rc875978461@nixpkgs.nixlore.dev>
In-Reply-To: <173419.patch.c5f9c896c5eb@nixpkgs.nixlore.dev>
References: <173419@nixpkgs.nixlore.dev> <173419.patch.c5f9c896c5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173419#discussion_r875978461
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -27,26 +27,21 @@
> [...]
>    };
>  
>    patches = [
>      # Explicitly move dbus configuration files to the store path rather than `/etc/dbus-1/services`.
>      ./0001-Explicitly-copy-dbus-files-into-the-store-dir.patch
>      ./0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
> -    # don't write cacheDir into home directory
> -    (fetchpatch {

Will be nice to remove the unused `fetchpatch` from args.
