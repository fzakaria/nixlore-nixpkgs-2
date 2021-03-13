From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: add optional libva and vulkan support
Date: Sat, 13 Mar 2021 11:01:15 +0000
Message-ID: <116007.rc593736585@nixpkgs.nixlore.dev>
In-Reply-To: <116007.patch.2fad2f2d6889@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev> <116007.patch.2fad2f2d6889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007#discussion_r593736585
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
> @@ -39,6 +39,12 @@
>  
>  , gsettings-desktop-schemas
>  , gnome3
> +
> +# For video acceleration under libva
> +, libvaSupport ? true, libva

```suggestion
# For video acceleration via VA-API (--enable-features=VaapiVideoDecoder)
, libvaSupport ? true, libva
```
