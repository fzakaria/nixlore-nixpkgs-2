From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.27
Date: Tue, 01 Aug 2023 20:21:49 +0000
Message-ID: <245680.rc1281115450@nixpkgs.nixlore.dev>
In-Reply-To: <245680.patch.c4ee3d504af9@nixpkgs.nixlore.dev>
References: <245680@nixpkgs.nixlore.dev> <245680.patch.c4ee3d504af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245680#discussion_r1281115450
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -1,32 +1,34 @@
> [...]
> -    mv $out/bin/${name} $out/bin/${pname}
> -
> -    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    install -m 444 -D ${appimageContents}/${name}.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/${name}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${name}'

use pname
