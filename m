From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Sat, 01 Apr 2023 12:36:31 +0000
Message-ID: <223939.rc1155105768@nixpkgs.nixlore.dev>
In-Reply-To: <223939.rc1155105056@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev> <223939.rc1155105056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#discussion_r1155105768
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -11,6 +11,7 @@
>  , useProfiles ? true
>  , preferGtk2 ? false
>  , settings32Bit ? false
> +, ibtSupport ? null

`lib` isnt bound there, the secondary attrset is what gets called with `callPackage`
