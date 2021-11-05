From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Fri, 05 Nov 2021 15:41:06 +0000
Message-ID: <144037.rc743772115@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739886935@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739886935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r743772115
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

@SuperSandro2000 
1. Renamed the directory name from `MarbleMarcher` to `marble-marcher`
2. Renamed the `pname` from `MarbleMarcher` to `marble-marcher`
3. Renamed the top-level name from `MarbleMarcher` to `marble-marcher`
