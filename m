From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools-lunarg: init at 1.2.141.0
Date: Mon, 16 Nov 2020 17:09:51 +0000
Message-ID: <103957.rc524431993@nixpkgs.nixlore.dev>
In-Reply-To: <103957.patch.929db7f52fcd@nixpkgs.nixlore.dev>
References: <103957@nixpkgs.nixlore.dev> <103957.patch.929db7f52fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103957#discussion_r524431993
X-GitHub-Login: doronbehar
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

> but the github readme says that these are largely written by LunarG.

So why not:

```suggestion
    description = "LunarG Vulkan Tools";
```
