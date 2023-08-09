From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-contrib: switch source to new separate repo
Date: Wed, 09 Aug 2023 18:11:06 +0000
Message-ID: <247578.rc1289001905@nixpkgs.nixlore.dev>
In-Reply-To: <247578.patch.ec22277ca6b5@nixpkgs.nixlore.dev>
References: <247578@nixpkgs.nixlore.dev> <247578.patch.ec22277ca6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247578#discussion_r1289001905
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -58,21 +66,20 @@ grimshot = stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "A helper for screenshots within sway";
> -    homepage = "https://github.com/swaywm/sway/tree/master/contrib";
> +    homepage = "https://github.com/OctopusET/sway-contrib";
>      license = licenses.mit;
>      platforms = platforms.all;
> -    maintainers = sway-unwrapped.meta.maintainers ++ (with maintainers; [ evils ]);
> +    maintainers = with maintainers; [ evils ];

This does change the maintainers, as you noted in the meantime but I'm fine/happy with it.
@Synthetica9 is this fine with you as well?
