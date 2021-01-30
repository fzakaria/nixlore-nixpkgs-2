From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Sat, 30 Jan 2021 11:55:49 +0000
Message-ID: <111151.rc567236892@nixpkgs.nixlore.dev>
In-Reply-To: <111151.rc566954919@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.rc566954919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r567236892
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    aarch64-linux = "1blzn42birpq2pbqz63ffzd0p2xcgrgmg2q6jmmabfjzmp0z7ax2";
> +    x86_64-darwin = "03w1c3p45nz1h3cf705d3n15c4rxsf1r448lcqkxaarsicxs32gw";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +  nativeBuildInputs = [ unzip ];
> +  unpackPhase = "unzip $src";
> +  installPhase = "install -D boundary $out/bin/boundary";

Ok fixed
