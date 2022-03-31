From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Thu, 31 Mar 2022 07:46:23 +0000
Message-ID: <152163.rc839283773@nixpkgs.nixlore.dev>
In-Reply-To: <152163.rc839265311@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev> <152163.rc839265311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#discussion_r839283773
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu2/default.nix b/pkgs/tools/misc/ncdu2/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    zig
> +  ];
> +
> +  buildInputs = [ ncurses ];
> +
> +  preInstall = ''
> +    export PREFIX="$out"
> +  '';

No, it needs to be an environment variable apparently.
