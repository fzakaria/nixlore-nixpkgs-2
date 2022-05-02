From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Mon, 02 May 2022 02:22:24 +0000
Message-ID: <169966.rc862561039@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc862377853@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc862377853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862561039
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -0,0 +1,419 @@
> [...]
> +    sed -i -e "s,@@BINARY@@,$out/bin/vmware," $out/share/applications/vmware-workstation.desktop
> +
> +
> +
> +    ## Apply executable permissions
> +    chmod +x $out/bin/*
> +    chmod +x $out/lib/vmware/bin/*
> +    chmod +x $out/lib/vmware/setup/*

Also did this to `chmod +x $dest/vmis-launcher $dest/sopython/* $dest/python/init.sh $dest/vmware-*`
