From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Fri, 24 Feb 2023 21:08:30 +0000
Message-ID: <217424.rc1117650149@nixpkgs.nixlore.dev>
In-Reply-To: <217424.patch.410971fc3597@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.patch.410971fc3597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117650149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -161,13 +192,17 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://www.zrythm.org";
> -    description = "Highly automated and intuitive digital audio workstation";
> -    maintainers = with maintainers; [ tshaynik magnetophon ];
> +    description = "Automated and intuitive digital audio workstation";
> +    maintainers = with maintainers; [
> +      tshaynik
> +      magnetophon
> +    ];

```suggestion
    maintainers = with maintainers; [ tshaynik magnetophon ];
```
nit
we don't need to change this. Doing it like this is fine.
