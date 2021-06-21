From: "beezow" <beezow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emuflight-configurator: init at 0.3.5
Date: Mon, 21 Jun 2021 02:33:49 +0000
Message-ID: <127524.rc655037575@nixpkgs.nixlore.dev>
In-Reply-To: <127524.rc654981621@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev> <127524.rc654981621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524#discussion_r655037575
X-GitHub-Login: beezow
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

 I ended up using https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/robotics/betaflight-configurator/ as a template, emuflight-configurator is a fork of the betaflight-configurator.
