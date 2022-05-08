From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreoffice-still: 7.1.8.1 -> 7.2.6.2
Date: Sun, 08 May 2022 17:08:57 +0000
Message-ID: <172046.rc867518295@nixpkgs.nixlore.dev>
In-Reply-To: <172046.patch.62e689da1287@nixpkgs.nixlore.dev>
References: <172046@nixpkgs.nixlore.dev> <172046.patch.62e689da1287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172046#discussion_r867518295
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/src-still/override.nix b/pkgs/applications/office/libreoffice/src-still/override.nix
> @@ -4,10 +4,10 @@ attrs:
> [...]
> -  configureFlags = attrs.configureFlags ++ [
> +    configureFlags = attrs.configureFlags ++ [
>      (lib.enableFeature kdeIntegration "kf5")
> -    "--with-commons-logging-jar=${commonsLogging}/share/java/commons-logging-1.2.jar"
> -    "--without-system-qrcodegen"
> +    "--without-system-zxing"
>    ];
> -  patches = attrs.patches or [] ++ [ ../xdg-open-brief.patch ]; # drop this when switching to 7.2

Can you also remove the file?
