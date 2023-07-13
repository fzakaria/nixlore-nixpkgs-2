From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 13 Jul 2023 14:39:14 +0000
Message-ID: <239969.rc1262661645@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244919121@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244919121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1262661645
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,140 @@
> [...]
> +    echo "Running meson setup"
> +    mkdir -p build
> +    meson setup \
> +      --cross-file=${crossFile} \
> +      -Dblas=${blasName} \
> +      -Dlapack=${lapackName} \
> +      build
> +  '';

> did you manage to get `pypaBuildHook` working

It did work at the moment, and it still does in the local branch. Could it just be the difference between `1.10.1` and `1.11.1`?
