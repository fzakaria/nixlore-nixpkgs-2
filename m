From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pouf: 0.5.1 -> 0.6.3
Date: Sat, 23 Sep 2023 13:56:35 +0000
Message-ID: <256064.rc1335011902@nixpkgs.nixlore.dev>
In-Reply-To: <256064.patch.3b3270942cf7@nixpkgs.nixlore.dev>
References: <256064@nixpkgs.nixlore.dev> <256064.patch.3b3270942cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256064#discussion_r1335011902
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pouf/default.nix b/pkgs/tools/misc/pouf/default.nix
> @@ -5,16 +5,20 @@
> [...]
> +    hash = "sha256-tW86b9a7u1jyfmHjwjs+5DaUujRZH+VhGQsj0CBj0yk=";
>    };
>  
> -  cargoSha256 = "1ikm9fqi37jznln2xsyzfm625lv8kwjzanpm3wglx2s1k1jkmcy9";
> +  cargoHash = "sha256-bHfopuizRXpkuSPGFUptH+KNkRSZa/FC3MmKQLhCYsY=";
> +
> +  cargoPatches = [
> +    ./Cargo.lock.patch

just curious, why do we need this Cargo.lock patch?
