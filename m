From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 13:56:41 +0000
Message-ID: <139887.rc718542359@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718542359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,115 +1,183 @@
> [...]
> -  nativeBuildInputs = [ cmake unzip ant jdk makeWrapper pandoc ];
> -
> -  buildInputs = [ boost zlib openssl R qtbase qtxmlpatterns qtsensors
> -                  qtwebengine qtwebchannel libuuid ];
> +  RSTUDIO_VERSION_MAJOR = "1";
> +  RSTUDIO_VERSION_MINOR = "4";
> +  RSTUDIO_VERSION_PATCH = "1717";
> +  version = "${RSTUDIO_VERSION_MAJOR}.${RSTUDIO_VERSION_MINOR}.${RSTUDIO_VERSION_PATCH}";

Why not use lib.versions.major/minor/majorMinor/etc?
