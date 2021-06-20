From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emuflight-configurator: init at 0.3.5
Date: Sun, 20 Jun 2021 19:57:11 +0000
Message-ID: <127524.rc654981621@nixpkgs.nixlore.dev>
In-Reply-To: <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev> <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524#discussion_r654981621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/emuflight-configurator/default.nix b/pkgs/applications/science/robotics/emuflight-configurator/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    genericName = "Flight controller configuration tool";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname;
> +  version = "0.3.5";
> +  src = fetchurl {
> +    url = "https://github.com/emuflight/EmuConfigurator/releases/download/${version}/emuflight-configurator_${version}_linux64.zip";

Why are we not building from source?
