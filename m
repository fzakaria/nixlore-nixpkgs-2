From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Thu, 16 Dec 2021 06:27:37 +0000
Message-ID: <150898.rc770255510@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r770255510
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/lsquic.nix b/pkgs/servers/invidious/lsquic.nix
> @@ -2,23 +2,23 @@
> [...]
> +      sha256 = "1m58rqnw8mp0219672qlw9iv16wz38rdfa29h4whxmrs1brqbc17";
>      };
>    });
>  in
>  stdenv.mkDerivation rec {
>    pname = "lsquic";
> -  version = "2.18.1";
> +  version = "3.0.3";

I didn’t test this yet, and I don’t know if I’ll have the time to test it in the next days, but AFAIK `lsquic.cr` always requires the lsquic version to match the tag of its version (see [README](https://github.com/iv-org/lsquic.cr#lsquic)).
