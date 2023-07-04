From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: support `aarch64-linux`
Date: Tue, 04 Jul 2023 14:34:07 +0000
Message-ID: <238506.rc1252110233@nixpkgs.nixlore.dev>
In-Reply-To: <238506.rc1252105585@nixpkgs.nixlore.dev>
References: <238506@nixpkgs.nixlore.dev> <238506.rc1252105585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238506#discussion_r1252110233
X-GitHub-Login: Enzime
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

Would be overkill in my opinion to pull it out into another PR, could move it to a separate commit but I personally think it's just a typo so it's fine as is
