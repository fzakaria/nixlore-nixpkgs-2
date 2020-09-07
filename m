From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Mon, 07 Sep 2020 13:24:08 +0000
Message-ID: <96697.rc484429901@nixpkgs.nixlore.dev>
In-Reply-To: <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r484429901
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xwayland.nix b/nixos/modules/programs/xwayland.nix
> @@ -0,0 +1,45 @@
> [...]
> +    '';
> +
> +    defaultFontPath = mkOption {
> +      type = types.str;
> +      default = optionalString config.fonts.fontDir.enable
> +        "/run/current-system/sw/share/X11/fonts";
> +      description = ''
> +        Default font path.  Setting this option causes Xwayland to be rebuilt.

Nit:
```suggestion
        Default font path. Setting this option causes Xwayland to be rebuilt.
```
