From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: refactor derivation
Date: Thu, 12 Oct 2023 15:57:19 +0000
Message-ID: <259479.rc1357041505@nixpkgs.nixlore.dev>
In-Reply-To: <259479.patch.f2938bf6ae5a@nixpkgs.nixlore.dev>
References: <259479@nixpkgs.nixlore.dev> <259479.patch.f2938bf6ae5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259479#discussion_r1357041505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -1,54 +1,67 @@
> [...]
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-QCrym8g5J1qwsFpU/PB8zZIWdM3YzOySknISSbQE4Sc=";
>    };
>  
> +  enableParallelBuilding = true;
> +
> +  #
> +  # Both the build and the check phase need a libtool path

We don't need the fences around the comment and also I don't think we need to comment this ata all.
