From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Wed, 07 Jul 2021 20:50:59 +0000
Message-ID: <121601.rc665697604@nixpkgs.nixlore.dev>
In-Reply-To: <121601.rc641974689@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.rc641974689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r665697604
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +    # Move docs and examples
> +    mkdir -p $out/share
> +    mv $out/JLink/Doc $out/share/docs
> +    mv $out/JLink/Samples $out/share/examples
> +
> +    # Move udev rule
> +    mkdir -p $out/lib/udev/rules.d

Of course, no problem. I added the necessary commands. Thank you for the feedback.
