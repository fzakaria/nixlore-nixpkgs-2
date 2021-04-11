From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Sun, 11 Apr 2021 22:32:27 +0000
Message-ID: <119096.rc611254925@nixpkgs.nixlore.dev>
In-Reply-To: <119096.rc611222473@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev> <119096.rc611222473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r611254925
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
> @@ -142,6 +161,7 @@ in pkgs.lib.mapAttrs mkKeyboardTest {
>        symbols.expect = [ "&" "[" "{" "}" "(" "=" "*" ")" "+" "]" "!" ];
>      };
>  
> +    extraConfig.console.keyMap = "dvorak-programmer";
>      extraConfig.services.xserver.layout = "us";
>      extraConfig.services.xserver.xkbVariant = "dvp";

thanks. i clarified it in the documentation
