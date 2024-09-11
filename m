From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Wed, 11 Sep 2024 17:07:22 +0000
Message-ID: <219169.rc1755185121@nixpkgs.nixlore.dev>
In-Reply-To: <219169.patch.289411e92bbc@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev> <219169.patch.289411e92bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#discussion_r1755185121
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasquatch/package.nix b/pkgs/by-name/sa/sasquatch/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/onekey-sec/sasquatch";
> +      description = "Set of patches to the standard unsquashfs utility (part of squashfs-tools) that attempts to add support for as many hacked-up vendor-specific SquashFS implementations as possible";
> +      license = licenses.gpl2Plus;
> +      maintainers = with maintainers; [ vlaci ];
> +      platforms = platforms.unix;
> +      mainprogram = [ (if bigEndian then "sasquatch-v4be" else "sasquatch") ];

`mainprogram` => `mainProgram`
