From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Repackage snapper-gui
Date: Sun, 17 Jan 2021 09:30:32 +0000
Message-ID: <109604.rc559111544@nixpkgs.nixlore.dev>
In-Reply-To: <109604.patch.db0fddeb5401@nixpkgs.nixlore.dev>
References: <109604@nixpkgs.nixlore.dev> <109604.patch.db0fddeb5401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109604#discussion_r559111544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snapper-gui/default.nix b/pkgs/applications/misc/snapper-gui/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    longDescription = ''
> +      A graphical user interface for the tool snapper for Linux filesystem
> +      snapshot management. It can compare snapshots and revert differences between snapshots.
> +      In simple terms, this allows root and non-root users to view older versions of files
> +      and revert changes. Currently works with btrfs, ext4 and thin-provisioned LVM volumes.
> +    '';
> +    homepage = "https://github.com/ricardomv/snapper-gui";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
