From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Wed, 02 Mar 2022 14:06:57 +0000
Message-ID: <157087.rc817723042@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r817723042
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

You missed the "and without a full stop":
```suggestion
    description = "Combines two or more raw images into an HDR";
```
