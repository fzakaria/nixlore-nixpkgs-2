From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Mon, 18 Oct 2021 21:43:31 +0000
Message-ID: <130151.rc731337633@nixpkgs.nixlore.dev>
In-Reply-To: <130151.rc731308405@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.rc731308405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r731337633
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/spacebar.nix b/pkgs/applications/plasma-mobile/spacebar.nix
> @@ -27,7 +29,9 @@ mkDerivation rec {
>      kirigami2
>      knotifications
>      kpeople
> +    libphonenumber
>      libqofono
> +    protobuf # Needed by libphonenumber

This can be resolved later on with participation of the maintainer: https://github.com/NixOS/nixpkgs/issues/142146
