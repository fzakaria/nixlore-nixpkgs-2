From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyan: init at 1.2.4
Date: Sat, 10 Sep 2022 18:13:16 +0000
Message-ID: <190027.rc967685904@nixpkgs.nixlore.dev>
In-Reply-To: <190027.rc964419611@nixpkgs.nixlore.dev>
References: <190027@nixpkgs.nixlore.dev> <190027.rc964419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190027#discussion_r967685904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26614,6 +26614,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Carbon;
>    };
>  
> +  cyan = callPackage ../applications/graphics/cyan {};

If it is a qt5 application requiring qt5 frameworks it must use it. I think not using it for only the wrapper should be fine
