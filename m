From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: support `aarch64-linux`
Date: Tue, 04 Jul 2023 14:31:06 +0000
Message-ID: <238506.rc1252105585@nixpkgs.nixlore.dev>
In-Reply-To: <238506.patch.4da27723f313@nixpkgs.nixlore.dev>
References: <238506@nixpkgs.nixlore.dev> <238506.patch.4da27723f313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238506#discussion_r1252105585
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fasmg/default.nix b/pkgs/development/compilers/fasmg/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>          bin = "source/macos/fasmg";
>          asm = "source/macos/fasmg.asm";
>        };
> -    }.${system} or (throw "Unsopported system: ${system}");
> +    }.${system} or (throw "Unsupported system: ${system}");

Sorry, meant this doesn't seem to belong to mullvad! :see_no_evil:
