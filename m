From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 19:38:38 +0000
Message-ID: <213871.rc1110271079@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110259265@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110259265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110271079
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

good point. going to change them.
