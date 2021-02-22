From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.0.3 -> 3.1.3
Date: Mon, 22 Feb 2021 13:15:21 +0000
Message-ID: <113731.rc580239978@nixpkgs.nixlore.dev>
In-Reply-To: <113731.patch.4515dfb6a231@nixpkgs.nixlore.dev>
References: <113731@nixpkgs.nixlore.dev> <113731.patch.4515dfb6a231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113731#discussion_r580239978
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -48,7 +50,9 @@ mkDerivation rec {
>      qtwebengine
>      qtquickcontrols2
>      qtgraphicaleffects
> +    qtwebsockets
>      sqlite
> +    libsecret

Please move `libsecret` up between `libcloudproviders` and `openssl` to maintain the alphabetical order.
