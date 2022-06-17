From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sokol: init at unstable-2022-06-13
Date: Fri, 17 Jun 2022 05:10:18 +0000
Message-ID: <177670.rc899766822@nixpkgs.nixlore.dev>
In-Reply-To: <177670.patch.d6b6545c9b2f@nixpkgs.nixlore.dev>
References: <177670@nixpkgs.nixlore.dev> <177670.patch.d6b6545c9b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177670#discussion_r899766822
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sokol/default.nix b/pkgs/development/libraries/sokol/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-dKHb6GTp5aJPuWWXI4ZYnhgdXs23gGWyPymGPGwxcLY=";
> +  };
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    runHook preInstall

```suggestion
```
