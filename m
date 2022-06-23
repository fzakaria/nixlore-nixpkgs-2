From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrf-command-line-tools: init at 10.16.0 , segger-jlink: init at 7.66
Date: Thu, 23 Jun 2022 11:54:45 +0000
Message-ID: <178667.rc904927827@nixpkgs.nixlore.dev>
In-Reply-To: <178667.patch.2c7830806174@nixpkgs.nixlore.dev>
References: <178667@nixpkgs.nixlore.dev> <178667.patch.2c7830806174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178667#discussion_r904927827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nrf-command-line-tools/default.nix b/pkgs/development/tools/misc/nrf-command-line-tools/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    aarch64-linux = {
> +      name = "linux-arm64";
> +      sha256 = "cffa4b8becdb5545705fd138422c648d809b520b7bc6c77b8b50aa1f79ebe845";
> +    };
> +    armv7l-linux = {
> +      name = "linux-armhf";
> +      sha256 = "c58d330152ae1ef588a5ee1d93777e18b341d4f6a2754642b0ddd41821050a3a";
> +    };

32 bit OS's don't have good support in NixOS.
