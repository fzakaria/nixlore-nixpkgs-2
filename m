From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monado: 21.0.0 -> unstable-2022-05-28
Date: Tue, 24 May 2022 17:36:55 +0000
Message-ID: <173907.rc880785300@nixpkgs.nixlore.dev>
In-Reply-To: <173907.patch.e428b1bca3b4@nixpkgs.nixlore.dev>
References: <173907@nixpkgs.nixlore.dev> <173907.patch.e428b1bca3b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173907#discussion_r880785300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/monado/default.nix b/pkgs/applications/graphics/monado/default.nix
> @@ -130,5 +120,8 @@ stdenv.mkDerivation rec {
>      license = licenses.boost;
>      maintainers = with maintainers; [ expipiplus1 prusnak ];
>      platforms = platforms.linux;
> +    # Seemed like the most obvious choice, package also includes
> +    # monado-ctl, monado-gui, monado-service

```suggestion
```
