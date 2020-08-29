From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noaa-apt: init at 1.2.0
Date: Sat, 29 Aug 2020 14:22:39 +0000
Message-ID: <96519.rc479654415@nixpkgs.nixlore.dev>
In-Reply-To: <96519.rc479613428@nixpkgs.nixlore.dev>
References: <96519@nixpkgs.nixlore.dev> <96519.rc479613428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96519#discussion_r479654415
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4568,7 +4568,7 @@ in
>  
>    isync = callPackage ../tools/networking/isync { };
>  
> -  itm-tools = callPackage ../development/tools/misc/itm-tools { };  
> +  itm-tools = callPackage ../development/tools/misc/itm-tools { };

Thank you! My Vim configuration deletes trailing whitespace upon file write. Now fixed.
