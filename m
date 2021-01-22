From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multimc: Update to latest development build
Date: Fri, 22 Jan 2021 09:48:59 +0000
Message-ID: <110439.rc562512229@nixpkgs.nixlore.dev>
In-Reply-To: <110439.patch.24667c0403f7@nixpkgs.nixlore.dev>
References: <110439@nixpkgs.nixlore.dev> <110439.patch.24667c0403f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110439#discussion_r562512229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -34,6 +34,6 @@ in mkDerivation rec {
>      '';
>      platforms = platforms.linux;
>      license = licenses.lgpl21Plus;
> -    maintainers = [ maintainers.cleverca22 ];
> +    maintainers = [ maintainers.cleverca22 maintainers.starcraft66 ];

```suggestion
    maintainers = with maintainers; [ cleverca22 starcraft66 ];
```
