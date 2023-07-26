From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requestly: init at 1.5.6
Date: Wed, 26 Jul 2023 08:40:58 +0000
Message-ID: <242276.rc1274578202@nixpkgs.nixlore.dev>
In-Reply-To: <242276.patch.35fc25f05ef0@nixpkgs.nixlore.dev>
References: <242276@nixpkgs.nixlore.dev> <242276.patch.35fc25f05ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242276#discussion_r1274578202
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/requestly/default.nix b/pkgs/tools/networking/requestly/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +let
> +  pname = "requestly";
> +  version = "1.5.6";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/requestly/requestly-desktop-app/releases/download/v${version}/Requestly-${version}.AppImage";

One single line is enough.
