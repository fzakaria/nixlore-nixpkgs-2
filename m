From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:10:45 +0000
Message-ID: <144037.rc739889948@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739886935@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739886935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739889948
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21005,6 +21005,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> +  MarbleMarcher = callPackage ../games/MarbleMarcher {};

I though about making it this way too but was hesitant since the name used for the repo and for the executable was CamelCased. And I also found some examples like `nixpkgs.SDL`, `nixpkgs.SPAdes`, `nixpkgs.SkypeExport`, `nixpkgs.Sylk` and many others so I decided to keep it this way.

Do you really think it would be really a good idea since the executable name is `MarbleMarcher`? I find this rather confusing when package name is kind of similar but still the executable is quite not the same. Or maybe you would like to see the executable be renamed too?
