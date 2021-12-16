From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Thu, 16 Dec 2021 13:39:28 +0000
Message-ID: <150898.rc770545984@nixpkgs.nixlore.dev>
In-Reply-To: <150898.rc770255510@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.rc770255510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r770545984
X-GitHub-Login: schnusch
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

You are probably right, so the update script should pick the lsquic version from *shard.lock*.
