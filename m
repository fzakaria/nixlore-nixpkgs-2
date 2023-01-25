From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reshape: init at 0.6.1
Date: Wed, 25 Jan 2023 05:13:16 +0000
Message-ID: <211357.rc1086211917@nixpkgs.nixlore.dev>
In-Reply-To: <211357.patch.398117d5b9bc@nixpkgs.nixlore.dev>
References: <211357@nixpkgs.nixlore.dev> <211357.patch.398117d5b9bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211357#discussion_r1086211917
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reshape/default.nix b/pkgs/development/tools/reshape/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-iX8qhDk0PP0AB3bJ6ck8AZ9SCErFH416ggAkgK8O900=";
> +  };
> +
> +  cargoPatches = [
> +    ./add-Cargo.lock.patch
> +  ];

You can replace the patch with a standalone Cargo.lock file, which is easier to read and generate. See `pkgs/development/libraries/rure/default.nix` for examples.
