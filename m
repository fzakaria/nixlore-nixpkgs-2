From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav-configurator: init at 3.0.2
Date: Thu, 25 Nov 2021 15:20:05 +0000
Message-ID: <147367.rc756977761@nixpkgs.nixlore.dev>
In-Reply-To: <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
References: <147367@nixpkgs.nixlore.dev> <147367.patch.5989d544011c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147367#discussion_r756977761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/inav-configurator/default.nix b/pkgs/applications/science/robotics/inav-configurator/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    genericName = "Flight controller configuration tool";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname;
> +  version = "3.0.2";
> +  src = fetchTarball {
> +    url = "https://github.com/iNavFlight/${pname}/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";

```suggestion
    url = "https://github.com/iNavFlight/inav-configurator/releases/download/${version}/INAV-Configurator_linux64_${version}.tar.gz";
```
