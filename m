From: "JohnJohnstone" <JohnJohnstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-blezz: init at unstable-2022-09-07
Date: Sat, 18 May 2024 19:04:47 +0000
Message-ID: <221729.rc1605883279@nixpkgs.nixlore.dev>
In-Reply-To: <221729.rc1605761049@nixpkgs.nixlore.dev>
References: <221729@nixpkgs.nixlore.dev> <221729.rc1605761049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221729#discussion_r1605883279
X-GitHub-Login: JohnJohnstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-blezz/package.nix b/pkgs/by-name/ro/rofi-blezz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ./0001-Patch-plugindir-to-output.patch
> +    ./0002-Patch-add-cairo.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    wrapGAppsHook3

Yeah it is not required. Based my package on `rofi-top` that uses it. I have removed the wrapper and `rofi-blezz` works as expected.
