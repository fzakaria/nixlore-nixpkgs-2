From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: More platforms, dynarec option, hello test, extra maintainer
Date: Fri, 06 Jan 2023 21:19:09 +0000
Message-ID: <206790.rc1063808257@nixpkgs.nixlore.dev>
In-Reply-To: <206790.rc1059691457@nixpkgs.nixlore.dev>
References: <206790@nixpkgs.nixlore.dev> <206790.rc1059691457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206790#discussion_r1063808257
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -5,77 +5,95 @@
> [...]
> +      description = "Lets you run x86_64 Linux programs on non-x86_64 Linux systems";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ gador OPNA2608 ];
> +      platforms = [ "x86_64-linux" "aarch64-linux" "riscv64-linux" "powerpc64le-linux" ];
> +    };
>    };
> -}
> +in

Meh, fine…
