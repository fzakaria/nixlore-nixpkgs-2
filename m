From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-top: init at unstable-2017-10-16
Date: Mon, 25 Jul 2022 05:41:50 +0000
Message-ID: <180887.rc928487384@nixpkgs.nixlore.dev>
In-Reply-To: <180887.rc928165305@nixpkgs.nixlore.dev>
References: <180887@nixpkgs.nixlore.dev> <180887.rc928165305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180887#discussion_r928487384
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-top/default.nix b/pkgs/applications/misc/rofi-top/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rofi-unwrapped
> +  ];
> +
> +  patches = [
> +    ./0001-Patch-plugindir-to-output.patch
> +    ./0002-Patch-add-cairo.patch
> +  ];
> +

patches location moved.
