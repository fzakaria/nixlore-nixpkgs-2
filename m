From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Wed, 14 Jul 2021 03:35:18 +0000
Message-ID: <125156.rc669255398@nixpkgs.nixlore.dev>
In-Reply-To: <125156.rc669213291@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev> <125156.rc669213291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r669255398
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/plasma-dialer/default.nix b/pkgs/applications/networking/plasma-dialer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ki18n
> +    kirigami2
> +    knotifications
> +    kpeople
> +    libphonenumber
> +    libpulseaudio
> +    libqofono
> +    protobuf # Needed by libphonenumber

Good question, though note that all uses of `libphonenumber` add `protobuf` as an additional dependency.

I think either way it's a smell about the packaging of `libphonenumber`.
