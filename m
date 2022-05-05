From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add systemd stage 1 support
Date: Thu, 05 May 2022 21:46:43 +0000
Message-ID: <170136.rc866338966@nixpkgs.nixlore.dev>
In-Reply-To: <170136.patch.acca3f4b812c@nixpkgs.nixlore.dev>
References: <170136@nixpkgs.nixlore.dev> <170136.patch.acca3f4b812c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170136#discussion_r866338966
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -143,7 +146,88 @@ in
> [...]
> +          cp ${cfg.font} $out
> +        '';
> +        "/etc/fonts/fonts.conf".text = ''
> +          <?xml version="1.0"?>
> +          <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
> +          <fontconfig>
> +              <dir>/etc/plymouth/fonts</dir>
> +          </fontconfig>

https://github.com/NixOS/nixpkgs/projects/51#card-81554195
