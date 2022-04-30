From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 30 Apr 2022 17:14:51 +0000
Message-ID: <169966.rc862377663@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.e1da7f4d4483@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.e1da7f4d4483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862377663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -0,0 +1,419 @@
> [...]
> +    ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/vmplayer
> +    ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/vmware-enter-serial
> +    ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/vmware-setup-helper
> +    ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/licenseTool
> +    ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/vmware-mount
> +    ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/vmware-fuseUI
> +    ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/vmware-app-control
> +    ln -s $out/lib/vmware/bin/appLoader $out/lib/vmware/bin/vmware-zenity

This could be compacted with a for loop.
