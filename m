From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] natron: 2.3.15 -> 2.4.0
Date: Fri, 25 Jun 2021 17:01:00 +0000
Message-ID: <121212.rc658911436@nixpkgs.nixlore.dev>
In-Reply-To: <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
References: <121212@nixpkgs.nixlore.dev> <121212.patch.2275ca80a8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121212#discussion_r658911436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
> @@ -132,8 +123,8 @@ stdenv.mkDerivation {
>        functionalities to Adobe After Effects and Nuke by The Foundry.
>      '';
>      homepage = "https://natron.fr/";
> -    license = lib.licenses.gpl2;
> -    maintainers = [ maintainers.puffnfresh ];
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with maintainers; [ puffnfresh vojta001 ];
>      platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    broken = stdenv.isAarch64;
```
