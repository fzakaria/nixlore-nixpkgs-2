From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Mon, 02 May 2022 02:21:33 +0000
Message-ID: <169966.rc862560897@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc862377485@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc862377485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862560897
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -0,0 +1,419 @@
> [...]
> +      VMISPYVERSION="39"
> +      EOF
> +
> +      mkdir -p $out/etc/vmware-installer/components
> +
> +      # create database of vmware guest tools (avoids vmware fetching them later)
> +      local database_filename=$out/etc/vmware-installer/database
> +      echo -n "" > $database_filename

Replaced with `touch`
