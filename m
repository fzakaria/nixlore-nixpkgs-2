From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Wed, 02 Mar 2022 14:10:45 +0000
Message-ID: <157087.rc817726695@nixpkgs.nixlore.dev>
In-Reply-To: <157087.rc817723042@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.rc817723042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r817726695
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      mkdir -p $out/share/icons/ $out/share/applications/
> +      cp ../data/images/logo.png $out/share/icons/hdrmerge.png
> +      cp $desktopItem/share/applications/* $out/share/applications/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jcelaya/hdrmerge";
> +    description = "Combines two or more raw images into an HDR.";

There seems to be a lot of packages that don't follow this but I got this same comment in a review a while ago from @SuperSandro2000 so I guess my advice to look at other packages was bad :P
