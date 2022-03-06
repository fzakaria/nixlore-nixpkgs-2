From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Transfer maintainership
Date: Sun, 06 Mar 2022 20:35:13 +0000
Message-ID: <163034.rc820283630@nixpkgs.nixlore.dev>
In-Reply-To: <163034.rc820277056@nixpkgs.nixlore.dev>
References: <163034@nixpkgs.nixlore.dev> <163034.rc820277056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163034#discussion_r820283630
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -147,7 +147,7 @@ in stdenv.mkDerivation rec {
>      homepage    = "https://signal.org/";
>      changelog   = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${version}";
>      license     = lib.licenses.agpl3Only;
> -    maintainers = with lib.maintainers; [ ixmatus primeos equirosa ];
> +    maintainers = with lib.maintainers; [ ];

Awesome, thanks a lot! I'm glad that it will be in good hands :)
