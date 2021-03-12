From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: add optional libva and vulkan support
Date: Fri, 12 Mar 2021 00:02:26 +0000
Message-ID: <116007.rc592816456@nixpkgs.nixlore.dev>
In-Reply-To: <116007.patch.2fad2f2d6889@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev> <116007.patch.2fad2f2d6889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007#discussion_r592816456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
> @@ -39,6 +39,9 @@
>  
>  , gsettings-desktop-schemas
>  , gnome3
> +
> +# For video acceleration under libva
> +, libvaSupport ? true, libva ? null

```suggestion
, libvaSupport ? true, libva
```
the package should not be null.
