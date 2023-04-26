From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix: 1.6.11 -> 1.8.14
Date: Wed, 26 Apr 2023 12:18:35 +0000
Message-ID: <228315.rc1177790440@nixpkgs.nixlore.dev>
In-Reply-To: <228315.patch.ff2a1c1590be@nixpkgs.nixlore.dev>
References: <228315@nixpkgs.nixlore.dev> <228315.patch.ff2a1c1590be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228315#discussion_r1177790440
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/motrix/default.nix b/pkgs/tools/networking/motrix/default.nix
> @@ -4,33 +4,36 @@
> [...]
> +
> +    install -Dm 444 ${appimageContents}/${pname}.desktop -t $out/share/applications
>      cp -r ${appimageContents}/usr/share/icons $out/share
> -  substituteInPlace $out/share/applications/${pname}.desktop \
> -    --replace 'Exec=AppRun' 'Exec=${pname}'
> +
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'

Nothing changed here, just add some blank lines and reformat.
