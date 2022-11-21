From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.opentelemetry: Init at 1.0.1
Date: Mon, 21 Nov 2022 12:52:43 +0000
Message-ID: <193160.rc1028000803@nixpkgs.nixlore.dev>
In-Reply-To: <193160.patch.3250c010deb5@nixpkgs.nixlore.dev>
References: <193160@nixpkgs.nixlore.dev> <193160.patch.3250c010deb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193160#discussion_r1028000803
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opentelemetry-cpp/default.nix b/pkgs/development/libraries/opentelemetry-cpp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    postFetch = ''
> +      touch $out/.git
> +    '';
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  pname = "opentelemetry-cpp";
> +  version = "1.6.1";

1.7.0 is already out. Is the nginx module compatible with this version?
