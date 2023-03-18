From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: 1.0.0-beta.4.5.62 -> 1.0.0-beta.4.6.3
Date: Sat, 18 Mar 2023 19:31:21 +0000
Message-ID: <221681.rc1141116579@nixpkgs.nixlore.dev>
In-Reply-To: <221681.patch.84d07952a1a1@nixpkgs.nixlore.dev>
References: <221681@nixpkgs.nixlore.dev> <221681.patch.84d07952a1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221681#discussion_r1141116579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -213,7 +215,11 @@ in stdenv.mkDerivation rec {
> [...]
>      homepage = "https://www.zrythm.org";
>      description = "Automated and intuitive digital audio workstation";
> -    maintainers = with maintainers; [ tshaynik magnetophon ];
> +    maintainers = with maintainers; [
> +      tshaynik
> +      magnetophon
> +      yuu
> +    ];

```suggestion
    maintainers = with maintainers; [ tshaynik magnetophon yuu ];
```
