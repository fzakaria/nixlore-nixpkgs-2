From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: init at 1.17.0
Date: Fri, 11 Nov 2022 10:42:34 +0000
Message-ID: <200423.rc1020101613@nixpkgs.nixlore.dev>
In-Reply-To: <200423.patch.7adf32776e0e@nixpkgs.nixlore.dev>
References: <200423@nixpkgs.nixlore.dev> <200423.patch.7adf32776e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200423#discussion_r1020101613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +        --replace 'Exec=AppRun' 'Exec=${pname}'
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Electron wrapper around YouTube Music";
> +    homepage = "https://th-ch.github.io/youtube-music/";
> +    license = licenses.mit;

sourceProvenance is missing
