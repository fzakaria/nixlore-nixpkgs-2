From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: 0.0.8 -> 0.0.9
Date: Fri, 16 Apr 2021 16:35:22 +0000
Message-ID: <119588.rc614978400@nixpkgs.nixlore.dev>
In-Reply-To: <119588.rc614763126@nixpkgs.nixlore.dev>
References: <119588@nixpkgs.nixlore.dev> <119588.rc614763126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119588#discussion_r614978400
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
> @@ -39,8 +31,8 @@ in
>      meta = with lib; {
>        description = "Resource efficient UPnP/DLNA renderer, optimal for Raspberry Pi, CuBox or a general MediaServer";
>        homepage = "https://github.com/hzeller/gmrender-resurrect";
> -      license = licenses.gpl2;
> +      license = licenses.gpl2Plus;
>        platforms = platforms.linux;
> -      maintainers = with maintainers; [ koral ashkitten ];

@ashkitten requested to be removed from the maintainers list earlier in this review.
