From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: Init at 1.8.8
Date: Sun, 01 Nov 2020 15:48:58 +0000
Message-ID: <91182.rc515637777@nixpkgs.nixlore.dev>
In-Reply-To: <91182.rc515505700@nixpkgs.nixlore.dev>
References: <91182@nixpkgs.nixlore.dev> <91182.rc515505700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91182#discussion_r515637777
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pcloud/default.nix b/pkgs/applications/networking/pcloud/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name;
> +    src = "${src}/pcloud";
> +  };
> +
> +in stdenv.mkDerivation {
> +  inherit name;

Corrected, thanks :-)
