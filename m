From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gummy: init at 0.1
Date: Sun, 27 Mar 2022 09:44:11 +0000
Message-ID: <164182.rc835880392@nixpkgs.nixlore.dev>
In-Reply-To: <164182.patch.adf885ca00c8@nixpkgs.nixlore.dev>
References: <164182@nixpkgs.nixlore.dev> <164182.patch.adf885ca00c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164182#discussion_r835880392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gummy/default.nix b/pkgs/tools/misc/gummy/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/Fushko/gummy";
> +    description = "Brightness and temperature manager for X11";
> +    longDescription = ''
> +      CLI screen manager for X11 that allows automatic and manual brightness/temperature adjustments,
> +      via backlight (currently only for embedded displays) and gamma. Multiple monitors are supported.
> +    '';
> +    mainProgram = "gummy";

```suggestion
```
that is the default
