From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] anbox: unbreak
Date: Tue, 05 Sep 2023 08:10:34 +0000
Message-ID: <253146.rc1315536437@nixpkgs.nixlore.dev>
In-Reply-To: <253146.rc1315333050@nixpkgs.nixlore.dev>
References: <253146@nixpkgs.nixlore.dev> <253146.rc1315333050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253146#discussion_r1315536437
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
> @@ -133,31 +150,19 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.postmarketos-image = callPackage ./anbox-image.nix { };
>  
>    meta = with lib; {
>      homepage = "https://anbox.io";
>      description = "Android in a box";
>      license = licenses.gpl2;
> -    maintainers = with maintainers; [ edwtjo ];
> +    maintainers = with maintainers; [ edwtjo samueldr ];

Oh sure, I dropped the patch.
