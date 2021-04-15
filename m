From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: 1.8.0 -> 1.9.0
Date: Thu, 15 Apr 2021 18:45:29 +0000
Message-ID: <119515.rc614310538@nixpkgs.nixlore.dev>
In-Reply-To: <119515.rc614150492@nixpkgs.nixlore.dev>
References: <119515@nixpkgs.nixlore.dev> <119515.rc614150492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119515#discussion_r614310538
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -64,10 +68,12 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    runHook postInstall
>    '';
>  
>    postFixup = /* sh */ ''
> -    substituteInPlace $out/share/applications/mailspring.desktop \
> +    substituteInPlace $out/share/applications/Mailspring.desktop \
>        --replace /usr/bin $out/bin

> This does not match anything.

Fixed, thanks!
