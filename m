From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sun, 15 Oct 2023 04:05:14 +0000
Message-ID: <243476.rc1359754453@nixpkgs.nixlore.dev>
In-Reply-To: <243476@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1359754453
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ayatana-indicators/default.nix b/pkgs/applications/misc/ayatana-indicators/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +      inherit (self) callPackage;
> +    in
> +    {
> +      ayatana-indicator-messages = callPackage ./ayatana-indicator-messages {
> +        inherit (lomiri) cmake-extras;
> +      };
> +    }
> +  )

what are you using this for?
