From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Mon, 07 Sep 2020 13:28:10 +0000
Message-ID: <96697.rc484431999@nixpkgs.nixlore.dev>
In-Reply-To: <96697.patch.eda7e23ea4c2@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.patch.eda7e23ea4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r484431999
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -364,6 +365,13 @@ in
>          '';
>        };
>  
> +      filesSection = mkOption {
> +        type = types.lines;
> +        default = "";
> +        example = ''FontPath "/path/to/my/fonts"'';
> +        description = "Contents of the first Files section of the X server configuration file.";

```suggestion
        description = "Contents of the first <literal>Files</literal> section of the X server configuration file.";
```
