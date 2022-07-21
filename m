From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: Build mangoapp and mangohudctl for gamescope integration
Date: Thu, 21 Jul 2022 22:33:17 +0000
Message-ID: <182378.rc927152007@nixpkgs.nixlore.dev>
In-Reply-To: <182378.patch.3705020d9706@nixpkgs.nixlore.dev>
References: <182378@nixpkgs.nixlore.dev> <182378.patch.3705020d9706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182378#discussion_r927152007
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -16,18 +17,23 @@
>  , libX11
>  , mangohud32
>  , vulkan-headers
> +, glew

tiny formatting nit: The existing attributes aren't sorted alphabetically, they're sorted by usage. For consistency it might be better just to put all the new `buildInputs` after `spdlog`.
