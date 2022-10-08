From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_gui: migrate to wxGTK32
Date: Sat, 08 Oct 2022 11:29:35 +0000
Message-ID: <195007.rc990630151@nixpkgs.nixlore.dev>
In-Reply-To: <195007.patch.8f31bb2012e6@nixpkgs.nixlore.dev>
References: <195007@nixpkgs.nixlore.dev> <195007.patch.8f31bb2012e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195007#discussion_r990630151
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26640,7 +26640,6 @@ with pkgs;
>  
>    spatialite_gui = callPackage ../applications/gis/spatialite-gui {
>      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa IOKit;
> -    wxGTK = wxGTK30-gtk3;
>    };

```suggestion
    wxGTK = wxGTK32;
  };
```
