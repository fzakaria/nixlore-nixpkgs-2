From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-cli: init at 1.19.0
Date: Mon, 01 Aug 2022 14:14:56 +0000
Message-ID: <180844.rc934582086@nixpkgs.nixlore.dev>
In-Reply-To: <180844.rc934474759@nixpkgs.nixlore.dev>
References: <180844@nixpkgs.nixlore.dev> <180844.rc934474759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180844#discussion_r934582086
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -380,6 +380,10 @@ with pkgs;
>  
>    coordgenlibs  = callPackage ../development/libraries/coordgenlibs { };
>  
> +  copilot-cli = callPackage ../tools/admin/copilot-cli {
> +    buildGoModule = buildGo118Module; # at least Go 1.18 is required

Removed
