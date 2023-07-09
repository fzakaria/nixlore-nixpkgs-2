From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: use upstream .desktop file
Date: Sun, 09 Jul 2023 13:25:44 +0000
Message-ID: <241188.rc1257483085@nixpkgs.nixlore.dev>
In-Reply-To: <241188.patch.33c64b520ad0@nixpkgs.nixlore.dev>
References: <241188@nixpkgs.nixlore.dev> <241188.patch.33c64b520ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241188#discussion_r1257483085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -117,18 +114,9 @@ rustPlatform.buildRustPackage rec {
>  
>    postInstall = ''
>      install -Dm0644 $src/extra/images/logo.svg $out/share/icons/hicolor/scalable/apps/lapce.svg
> +    install -Dm0644 $src/extra/linux/dev.lapce.lapce.desktop $out/share/applications/lapce.desktop

Don't we need to fix this up https://github.com/lapce/lapce/blob/master/extra/linux/dev.lapce.lapce.desktop#L11
