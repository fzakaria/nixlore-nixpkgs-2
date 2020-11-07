From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: add branch 6.2
Date: Sat, 07 Nov 2020 11:55:25 +0000
Message-ID: <97683.rc519169895@nixpkgs.nixlore.dev>
In-Reply-To: <97683.patch.25a0138dede3@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev> <97683.patch.25a0138dede3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683#discussion_r519169895
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake62.nix b/pkgs/servers/foundationdb/cmake62.nix
> @@ -0,0 +1,130 @@
> [...]
> +          done)
> +        '';
> +
> +        outputs = [ "out" "dev" "lib" "pythonsrc" ];
> +
> +        meta = with stdenv.lib; {
> +          description = "Open source, distributed, transactional key-value store";
> +          homepage    = https://www.foundationdb.org;

I think this should be quoted, as [direct url syntax is deprecated](https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md)
