From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Sun, 19 Feb 2023 16:48:57 +0000
Message-ID: <213871.rc1111276857@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110261052@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110261052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1111276857
X-GitHub-Login: hadilq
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

done in [e6ecb9f](https://github.com/NixOS/nixpkgs/pull/213871/commits/e6ecb9f2c97dc68d379c600c91bf0d25bbc2d881). Let me know if it's okay so I squash my commits.
