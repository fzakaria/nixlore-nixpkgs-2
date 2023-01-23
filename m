From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.2.13801
Date: Mon, 23 Jan 2023 22:19:00 +0000
Message-ID: <206288.rc1084629584@nixpkgs.nixlore.dev>
In-Reply-To: <206288.rc1063964231@nixpkgs.nixlore.dev>
References: <206288@nixpkgs.nixlore.dev> <206288.rc1063964231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206288#discussion_r1084629584
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    cp -r ${appimageContents}/.DirIcon $out/share/icons/${name}.svg
> +    cp -r ${desktopItem}/share/applications/*  $out/share/applications/
> +    makeWrapper ${appimage}/bin/${name} $out/bin/${name} --append-flags "--update-failed"
> +  '';
> +  meta = with lib; {
> +    description = "Jetbrains Toolbox";
> +    homepage = "https://jetbrains.com/";
> +    license = licenses.gpl3Only;

Good question, you are most probably right.
