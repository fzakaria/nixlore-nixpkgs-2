From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: init at 0.5.1
Date: Sat, 01 May 2021 19:04:25 +0000
Message-ID: <121422.rc624551319@nixpkgs.nixlore.dev>
In-Reply-To: <121422.patch.a6293df119b0@nixpkgs.nixlore.dev>
References: <121422@nixpkgs.nixlore.dev> <121422.patch.a6293df119b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121422#discussion_r624551319
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/goverlay/default.nix b/pkgs/tools/graphics/goverlay/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    # See https://github.com/benjamimgois/goverlay/pull/124
> +    (fetchpatch {
> +      url = "https://github.com/benjamimgois/goverlay/commit/1a7e9eee5113c45e93000dfd41f79b36fd169475.patch";
> +      sha256 = "sha256-qTRuULv/NLuZLdejC34JS1T+jKvdRyVQSzCBXtOaRME=";
> +    })
> +
> +    # Find MangoHud & vkBasalt Vulkan layers using the XDG Base Directory Specification
> +    ./find-xdg-data-files.patch

There is an issue for this upstream: https://github.com/benjamimgois/goverlay/issues/53, but the changes required upstream would be different.
