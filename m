From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app-enhanced: init at 2.0.16-5
Date: Thu, 18 Nov 2021 18:56:14 +0000
Message-ID: <146520.rc752536173@nixpkgs.nixlore.dev>
In-Reply-To: <146520.rc752519274@nixpkgs.nixlore.dev>
References: <146520@nixpkgs.nixlore.dev> <146520.rc752519274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146520#discussion_r752536173
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notion-app-enhanced/default.nix b/pkgs/applications/office/notion-app-enhanced/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Notion Desktop builds with Notion Enhancer for Windows, MacOS and Linux.";
> +    homepage = "https://github.com/notion-enhancer/desktop";

@SuperSandro2000 
> Do they not contain the source code? If not we need to set the license to unfree not unlicense (which is a license name).

Thanks you. I changed it to `unfree`.
