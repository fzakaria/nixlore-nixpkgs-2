From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: Fix kdialog not found
Date: Sun, 21 Aug 2022 15:34:12 +0000
Message-ID: <187713.rc950863705@nixpkgs.nixlore.dev>
In-Reply-To: <187713.patch.ed3b06d8b5ef@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev> <187713.patch.ed3b06d8b5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713#discussion_r950863705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
> @@ -83,6 +83,10 @@ let
>        runHook postInstall
>      '';
>  
> +    fixupPhase = ''

```suggestion
    postInstall = ''
```
