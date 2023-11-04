From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspeedhack: init at 0.1
Date: Sat, 04 Nov 2023 15:08:22 +0000
Message-ID: <202212.rc1382413630@nixpkgs.nixlore.dev>
In-Reply-To: <202212.patch.c69735301a52@nixpkgs.nixlore.dev>
References: <202212@nixpkgs.nixlore.dev> <202212.patch.c69735301a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202212#discussion_r1382413630
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libspeedhack/default.nix b/pkgs/tools/misc/libspeedhack/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-+ymV3hWeNtnaUBPkbELhloQ1UVf1vAwXnPOMj2aun54=";
> +  };
> +
> +  patches = [
> +    ./fix_paths.patch
> +  ];

seems like the patch does a bit more then just fixing the paths and it also doesn't seem to nixos specific so would be nice if we could get it upstream
