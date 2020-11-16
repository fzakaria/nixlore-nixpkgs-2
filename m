From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools-lunarg: init at 1.2.141.0
Date: Mon, 16 Nov 2020 19:58:19 +0000
Message-ID: <103957.rc524535851@nixpkgs.nixlore.dev>
In-Reply-To: <103957.rc524431993@nixpkgs.nixlore.dev>
References: <103957@nixpkgs.nixlore.dev> <103957.rc524431993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103957#discussion_r524535851
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools/default.nix b/pkgs/tools/graphics/vulkan-tools/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with stdenv.lib; {
> -    description = "LunarG Vulkan loader";
> +    description = "Khronos Vulkan Tools";

Probably because that would make confusion between the two worse.
