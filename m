From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootctl: init at 1.1-6
Date: Mon, 15 May 2023 14:42:50 +0000
Message-ID: <232051.rc1193946588@nixpkgs.nixlore.dev>
In-Reply-To: <232051.rc1193933814@nixpkgs.nixlore.dev>
References: <232051@nixpkgs.nixlore.dev> <232051.rc1193933814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232051#discussion_r1193946588
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mlxbf-bootctl/default.nix b/pkgs/tools/misc/mlxbf-bootctl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "Mellanox";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    hash = "sha256-F49ZZtty+NARXA/doAFLhsQn4XkPW6GWLXGy4waIaM0=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p "$out"/bin

True but it doesn't hurt, does it? I'll change it just for you though ;)
