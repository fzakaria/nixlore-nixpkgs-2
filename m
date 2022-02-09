From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 09 Feb 2022 22:23:14 +0000
Message-ID: <158534.rc803139475@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r803139475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/MoltenVK/default.nix b/pkgs/os-specific/darwin/MoltenVK/default.nix
> @@ -0,0 +1,205 @@
> [...]
> +        owner = "KhronosGroup";
> +        repo = "spirv-tools";
> +        rev = "45dd184c790d6bfc78a5a74a10c37e888b1823fa";
> +        hash = "sha256-DSqZlwfNTbN4fyIrVBKltm5U2U4GthW3L+Ksw4lSVG8=";
> +      };
> +      meta = old.meta // {
> +        platforms = old.meta.platforms ++ lib.platforms.darwin;
> +      };

Please adjust the original meta attribute because the package should their also support darwin.
