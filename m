From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-configurator: init at 2022-08-22
Date: Wed, 28 Sep 2022 22:16:56 +0000
Message-ID: <193372.rc982905640@nixpkgs.nixlore.dev>
In-Reply-To: <193372.patch.ea6b6a46b6eb@nixpkgs.nixlore.dev>
References: <193372@nixpkgs.nixlore.dev> <193372.patch.ea6b6a46b6eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193372#discussion_r982905640
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-configurator/default.nix b/pkgs/tools/misc/coreboot-configurator/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      --replace '/usr/bin/systemctl' '/run/current-system/sw/bin/systemctl' \
> +      --replace '/usr/sbin/nvramtool' '${nvramtool}/bin/nvramtool'
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple GUI to change settings in Coreboot's CBFS";
> +    homepage = "https://support.starlabs.systems/kb/guides/coreboot-configurator";
> +    license = licenses.gpl2;

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
