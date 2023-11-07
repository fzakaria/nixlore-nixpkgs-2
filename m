From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkcord4: 0.0.12 -> 0.0.16-1
Date: Tue, 07 Nov 2023 22:26:04 +0000
Message-ID: <259394.rc1385666043@nixpkgs.nixlore.dev>
In-Reply-To: <259394.rc1385226517@nixpkgs.nixlore.dev>
References: <259394@nixpkgs.nixlore.dev> <259394.rc1385226517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259394#discussion_r1385666043
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
> @@ -52,12 +52,11 @@ buildGoModule rec {
> [...]
> +    install -D -m 444 internal/icons/hicolor/scalable/apps/logo.svg $out/share/icons/hicolor/scalable/apps/gtkcord4.svg
>    '';
>  
> -  vendorHash = "sha256-LCLZBcYiexffvCr4vdZdIwNKo0s4mqPc6KxRumRhf1Y=";
> +  vendorHash = "sha256-OoJA87jorUO/Qp3IuOMrTNi1GOhv+tiVU02r6uV79PI=";
>  
>    meta = with lib; {
>      description = "GTK4 Discord client in Go, attempt #4.";

> > Would it be okay to also take that chance to move it to `pkgs/by-name`?
> 
> No, you don't have to do that.

As I understand it, that will be done automatically eventually: https://github.com/NixOS/nixpkgs/pull/211832
