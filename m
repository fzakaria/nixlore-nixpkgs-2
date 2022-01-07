From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 14:27:09 +0000
Message-ID: <150548.rc780296775@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc780240136@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc780240136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r780296775
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pipewire,
> +
> +  # options
> +  enableDocs ? true,
> +  enableGI ? stdenv.hostPlatform == stdenv.buildPlatform
> +}:
> +let
> +  mesonEnable = b: if b then "enabled" else "disabled";

Maybe this can go into some common module at some point then?
