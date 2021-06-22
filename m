From: "beezow" <beezow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emuflight-configurator: init at 0.3.5
Date: Tue, 22 Jun 2021 00:04:49 +0000
Message-ID: <127524.rc655784184@nixpkgs.nixlore.dev>
In-Reply-To: <127524.rc654981578@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev> <127524.rc654981578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524#discussion_r655784184
X-GitHub-Login: beezow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/emuflight-configurator/default.nix b/pkgs/applications/science/robotics/emuflight-configurator/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [ wrapGAppsHook unzip ];
> +
> +  buildInputs = [ gsettings-desktop-schemas gtk3 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin \
> +             $out/opt/${pname}

Moved to share
