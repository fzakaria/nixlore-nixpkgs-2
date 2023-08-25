From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwg-displays: added missing dependency
Date: Fri, 25 Aug 2023 05:37:23 +0000
Message-ID: <249909.rc1305161330@nixpkgs.nixlore.dev>
In-Reply-To: <249909.patch.aeb2939227a7@nixpkgs.nixlore.dev>
References: <249909@nixpkgs.nixlore.dev> <249909.patch.aeb2939227a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249909#discussion_r1305161330
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -31,6 +32,7 @@ python310Packages.buildPythonApplication rec {
>    ];
>  
>    propagatedBuildInputs = [
> +    wlr-randr

The rest seems alphabetically sorted, so adhere to that
