From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: 4.5.2 -> 4.5.4
Date: Mon, 09 May 2022 12:06:14 +0000
Message-ID: <172104.rc867938772@nixpkgs.nixlore.dev>
In-Reply-To: <172104.rc867557415@nixpkgs.nixlore.dev>
References: <172104@nixpkgs.nixlore.dev> <172104.rc867557415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172104#discussion_r867938772
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30511,7 +30511,7 @@ with pkgs;
>    weston = callPackage ../applications/window-managers/weston { };
>  
>    whalebird = callPackage ../applications/misc/whalebird {
> -    electron = electron_14;
> +    electron = electron_18;

Done.
