From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monado: 21.0.0 -> unstable-2022-05-28
Date: Mon, 23 May 2022 06:29:59 +0000
Message-ID: <173907.rc879066165@nixpkgs.nixlore.dev>
In-Reply-To: <173907.patch.e428b1bca3b4@nixpkgs.nixlore.dev>
References: <173907@nixpkgs.nixlore.dev> <173907.patch.e428b1bca3b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173907#discussion_r879066165
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
> @@ -46,25 +46,16 @@
> [...]
> -    # https://github.com/NixOS/nixpkgs/issues/137245
> -    # Fix warning after Vulkan 1.2.174 VK_NULL_HANDLE change
> -    (fetchpatch {
> -      url = "https://gitlab.freedesktop.org/monado/monado/-/commit/c47775a95d8e139a2f234063793eb6726f830510.patch";
> -      sha256 = "093ymvi9ifpk4vyjcwhhci9cnscxwbv5f80xdbppcqa0j92nmkmp";
> -    })
> -  ];
> -

Since removing the patches, `fetchPatch` can be removed from above
