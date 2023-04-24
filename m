From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Mon, 24 Apr 2023 20:45:10 +0000
Message-ID: <227560.rc1175765520@nixpkgs.nixlore.dev>
In-Reply-To: <227560.patch.edcad332d938@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.patch.edcad332d938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1175765520
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -90,6 +90,11 @@ rec {
>      config = "mipsel-unknown-linux-gnu";
>    } // platforms.fuloong2f_n32;
>  
> +  loongnix = {
> +    config = "loongarch64-unknown-linux-gnu";
> +    gcc = { arch = "loongarch64"; };

What's this line required for?
