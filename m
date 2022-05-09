From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreoffice-still: 7.1.8.1 -> 7.2.6.2
Date: Mon, 09 May 2022 09:49:08 +0000
Message-ID: <172046.rc867834613@nixpkgs.nixlore.dev>
In-Reply-To: <172046.rc867547081@nixpkgs.nixlore.dev>
References: <172046@nixpkgs.nixlore.dev> <172046.rc867547081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172046#discussion_r867834613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/src-still/override.nix b/pkgs/applications/office/libreoffice/src-still/override.nix
> @@ -6,8 +6,8 @@ attrs:
>    '';
>    configureFlags = attrs.configureFlags ++ [
>      (lib.enableFeature kdeIntegration "kf5")
> -    "--with-commons-logging-jar=${commonsLogging}/share/java/commons-logging-1.2.jar"
> -    "--without-system-qrcodegen"
> +    "--without-system-zxing"

Instead of using some version that they vendored which could be missing patches, updates and nixos workaround we should use our version again especially if the pc file bug is fixed.
