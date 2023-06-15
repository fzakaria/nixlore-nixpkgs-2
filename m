From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: support most of the arches
Date: Thu, 15 Jun 2023 17:01:34 +0000
Message-ID: <236581.rc1231316223@nixpkgs.nixlore.dev>
In-Reply-To: <236581.rc1227852601@nixpkgs.nixlore.dev>
References: <236581@nixpkgs.nixlore.dev> <236581.rc1227852601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236581#discussion_r1231316223
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zrok/default.nix b/pkgs/tools/networking/zrok/default.nix
> @@ -1,15 +1,37 @@
> [...]
> +    inherit sha256;
>    };
> 
> +  updateScript = ./update.sh;
> +
>    installPhase = let
>      interpreter = "$(< \"$NIX_CC/nix-support/dynamic-linker\")";
>    in ''

Thanks. I dropped the darwin stuff since I don't have the hardware to test it.
