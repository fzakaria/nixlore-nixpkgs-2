From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Sat, 24 Jul 2021 20:31:21 +0000
Message-ID: <129176.rc676041536@nixpkgs.nixlore.dev>
In-Reply-To: <129176.rc663428968@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev> <129176.rc663428968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#discussion_r676041536
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/beam-book/default.nix b/pkgs/tools/misc/beam-book/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  inherit pname version;
> +
> +  srcs = [ book erlangGenOp ];
> +
> +  outputs = [ "out" "pdf" ];

In that case, everything should go to `doc` output then?
