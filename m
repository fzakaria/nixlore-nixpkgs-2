From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2021-08-30 -> unstable-2021-12-17
Date: Mon, 20 Dec 2021 18:04:37 +0000
Message-ID: <151118.rc772569937@nixpkgs.nixlore.dev>
In-Reply-To: <151118.rc771845113@nixpkgs.nixlore.dev>
References: <151118@nixpkgs.nixlore.dev> <151118.rc771845113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151118#discussion_r772569937
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ngn-k/default.nix b/pkgs/development/interpreters/ngn-k/default.nix
> @@ -31,21 +31,25 @@ useStdenv.mkDerivation {
> [...]
>    inherit doCheck;
>  
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 k "$out/bin/k"
>      install -Dm755 repl.k "$out/bin/k-repl"
> +    install -Dm755 libk.so "$out/lib/libk.so"
> +    install -Dm644 k.h "$out/include/k.h"

Done.
