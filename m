From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ithc: init at unstable-2022-06-07
Date: Sun, 24 Jul 2022 07:38:27 +0000
Message-ID: <181330.rc928211573@nixpkgs.nixlore.dev>
In-Reply-To: <181330.rc928165151@nixpkgs.nixlore.dev>
References: <181330@nixpkgs.nixlore.dev> <181330.rc928165151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181330#discussion_r928211573
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ithc/default.nix b/pkgs/os-specific/linux/ithc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "ithc-linux";
> +    rev = "5af2a2213d2f3d944b19ec7ccdb96f16d56adddb";
> +    hash = "sha256-p4TooWUOWPfNdePE18ESmRJezPDAl9nLb55LQtkJiSg=";
> +  };
> +
> +  setSourceRoot = ''
> +    export sourceRoot=$(pwd)/source/src
> +  '';

I've just pushed an update.
The original version was based on the `xpadneo` module who was defined this way.
When I applied your suggestion it failed to build so I made additional modifications (especially removed the call to depmod). 

Please, can you confirm this is the right way to build a module on nixos ?
