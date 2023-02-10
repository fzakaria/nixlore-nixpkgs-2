From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: 2.24.2 -> 2.26.3
Date: Fri, 10 Feb 2023 16:52:19 +0000
Message-ID: <215310.rc1102999618@nixpkgs.nixlore.dev>
In-Reply-To: <215310@nixpkgs.nixlore.dev>
References: <215310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215310#discussion_r1102999618
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
> @@ -23,17 +24,19 @@
> [...]
> +, irr1
> +, speexdsp
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "dosbox-staging";
> -  version = "0.78.1";
> +  version = "0.80.1";

Leaking?
