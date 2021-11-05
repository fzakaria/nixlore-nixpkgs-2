From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Fri, 05 Nov 2021 14:10:12 +0000
Message-ID: <144037.rc743694152@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739886935@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739886935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r743694152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21005,6 +21005,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> +  MarbleMarcher = callPackage ../games/MarbleMarcher {};

> Then maybe rename the package (pname) as well?

yes please.

> Do you really think it would be really a good idea since the executable name is MarbleMarcher?

The main binary name does not need to match the package name. If someone would search for the package he/she would probably search for marble and this would make it easier. I also think at least sdl should be renamed to be lowercase which makes it easier to find.
