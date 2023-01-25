From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.3.1 -> 0.4
Date: Wed, 25 Jan 2023 18:38:19 +0000
Message-ID: <212600.rc1087036115@nixpkgs.nixlore.dev>
In-Reply-To: <212600.rc1086938396@nixpkgs.nixlore.dev>
References: <212600@nixpkgs.nixlore.dev> <212600.rc1086938396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212600#discussion_r1087036115
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -40,41 +48,43 @@ stdenv.mkDerivation rec {
> [...]
> -    install -d $out/bin
> -    install -m755 dwl $out/bin
> +
> +    install -Dm755 -t $out/bin/ dwl
> +    installManPage dwl.1
> +
>      runHook postInstall
>    '';

Yes. I will reuse this.
