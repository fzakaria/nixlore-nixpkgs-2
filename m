From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 18:55:53 +0000
Message-ID: <213871.rc1110215988@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110104104@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110104104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110215988
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix b/pkgs/development/mobile/androidenv/examples/shell-with-emulator.nix
> @@ -0,0 +1,150 @@
> [...]
> +  pkgs ? import nixpkgsSource {
> +    config.allowUnfree = true;
> +  },
> +  */
> +
> +  # If you want to use the in-tree version of nixpkgs:
> +  pkgs ? import ../../../../.. {
> +    config.allowUnfree = true;

when for the first time I saw the `shell.nix` example, personally, it was helpful for me to get the point. However, if you think it needs more clarification, just let me know more about it. Thanks!
