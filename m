From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 19:51:27 +0000
Message-ID: <213871.rc1110288183@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110259265@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110259265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110288183
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
> @@ -0,0 +1,150 @@
> [...]
> +        fi
> +      done
> +
> +      touch "$out"
> +    '';
> +
> +    shell-with-emulator-avdmanager-create-avd-test =pkgs.runCommand "shell-with-emulator-avdmanager-create-avd-test" {
> +      buildInputs = [ androidSdk androidEmulator jdk ];

Fixed in [1a2a26a](https://github.com/NixOS/nixpkgs/pull/213871/commits/1a2a26a2a97de7a7c46b49d52344508afe9e1c24)
