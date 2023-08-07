From: "elmarx" <elmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OrangePi r1 plus lts
Date: Mon, 07 Aug 2023 10:26:17 +0000
Message-ID: <230452.rc1285682852@nixpkgs.nixlore.dev>
In-Reply-To: <230452.rc1275521852@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev> <230452.rc1275521852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452#discussion_r1285682852
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -145,6 +146,30 @@ in {
> [...]
> +      cp tools/loaderimage tools/trust_merger $out/bin
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "https://opensource.rock-chips.com/wiki_U-Boot";
> +      description = "Tools required to create u-boot images for rockchip based boards";
> +      license = licenses.gpl2;
> +      maintainers = with maintainers; [ zauberpony ];

yes, I renamed my github account already a few years ago. 
What do you think, should I fix/change this with a separate PR, or can I just add a commit to this PR?
