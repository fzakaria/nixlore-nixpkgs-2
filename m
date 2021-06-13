From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] whitesur-icon-theme: init at 2021-05-20
Date: Sun, 13 Jun 2021 18:38:54 +0000
Message-ID: <126491.rc650562041@nixpkgs.nixlore.dev>
In-Reply-To: <126491.patch.f976ba7bd08b@nixpkgs.nixlore.dev>
References: <126491@nixpkgs.nixlore.dev> <126491.patch.f976ba7bd08b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126491#discussion_r650562041
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    sed -i "s/#363636/#dedede/g" $out/share/icons/WhiteSur-dark/{actions,devices,places,status}/{16,22,24}/*
> +    sed -i "s/#363636/#dedede/g" $out/share/icons/WhiteSur-dark/actions/32/*
> +    sed -i "s/#363636/#dedede/g" $out/share/icons/WhiteSur-dark/{actions,apps,categories,emblems,devices,mimes,places,status}/symbolic/*
> +
> +    for f in actions animations apps categories devices emblems mimes places status; do
> +      ln -sf $out/share/icons/WhiteSur/$f $out/share/icons/WhiteSur/$f@2x
> +      ln -sf $out/share/icons/WhiteSur-dark/$f $out/share/icons/WhiteSur-dark/$f@2x
> +    done

```suggestion
    done
    
    runHook postInstall
```
