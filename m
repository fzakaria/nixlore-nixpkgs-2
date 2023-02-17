From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 19:31:00 +0000
Message-ID: <213871.rc1110261052@nixpkgs.nixlore.dev>
In-Reply-To: <213871.patch.a05928d7fed8@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.patch.a05928d7fed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110261052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
> @@ -0,0 +1,150 @@
> [...]
> +    inherit config pkgs;
> +    licenseAccepted = true;
> +  };*/
> +
> +  # Otherwise, just use the in-tree androidenv:
> +  androidEnv = pkgs.callPackage ./.. {
> +    inherit config pkgs;
> +    licenseAccepted = true;

I am not sure if this goes with hydra.
