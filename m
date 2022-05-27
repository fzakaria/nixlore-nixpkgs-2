From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honggfuzz: Use LLVM 12
Date: Fri, 27 May 2022 17:16:57 +0000
Message-ID: <174149.rc883800955@nixpkgs.nixlore.dev>
In-Reply-To: <174149.patch.d75f202ce494@nixpkgs.nixlore.dev>
References: <174149@nixpkgs.nixlore.dev> <174149.patch.d75f202ce494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174149#discussion_r883800955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/honggfuzz/default.nix b/pkgs/tools/security/honggfuzz/default.nix
> @@ -45,7 +45,7 @@ let
>        homepage = "https://honggfuzz.dev/";
>        license = lib.licenses.asl20;
>        platforms = [ "x86_64-linux" ];
> -      maintainers = with lib.maintainers; [ cpu ];
> +      maintainers = with lib.maintainers; [ cpu chivay ];
>      };
>    };
>  in honggfuzz

Why do we have this let in here?
