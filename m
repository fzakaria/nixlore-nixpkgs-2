From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 09 Feb 2022 22:40:08 +0000
Message-ID: <158534.rc803149887@nixpkgs.nixlore.dev>
In-Reply-To: <158534.rc803139475@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev> <158534.rc803139475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#discussion_r803149887
X-GitHub-Login: reckenrode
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

Sure. I wasn’t sure whether that should be a separate PR, but I can do it here.
