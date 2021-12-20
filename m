From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] allow extra args to be passed to mkExt4Fs
Date: Mon, 20 Dec 2021 20:25:33 +0000
Message-ID: <151408.rc772647562@nixpkgs.nixlore.dev>
In-Reply-To: <151408.patch.3cac7e52af50@nixpkgs.nixlore.dev>
References: <151408@nixpkgs.nixlore.dev> <151408.patch.3cac7e52af50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151408#discussion_r772647562
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -33,6 +32,15 @@ in
> [...]
>  
>    options.sdImage = {
> +    makeFsExtraArgs = mkOption {
> +      default = {
> +        compressImage = true;
> +      };
> +      description = ''
> +        Extra args to pass to make-ext4-fs.nix .

Maybe link to the file? You'll need to check the right syntax for that though.
