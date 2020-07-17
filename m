From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.44.1 -> 1.45.0
Date: Fri, 17 Jul 2020 18:40:21 +0000
Message-ID: <93364.rc456612494@nixpkgs.nixlore.dev>
In-Reply-To: <93364.patch.cd50431c91e5@nixpkgs.nixlore.dev>
References: <93364@nixpkgs.nixlore.dev> <93364.patch.cd50431c91e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93364#discussion_r456612494
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_45.nix b/pkgs/development/compilers/rust/1_45.nix
> @@ -0,0 +1,42 @@
> [...]
> +  rustcVersion = "1.45.0";
> +  rustcSha256 = "0z6dh0yd3fcm3qh960wi4s6fa6pxz9mh77psycsqfkkx5kqra15s";
> +
> +  # Note: the version MUST be one version prior to the version we're
> +  # building
> +  bootstrapVersion = "1.44.1";
> +
> +  # fetch hashes by running `print-hashes.sh 1.45.1`

Nit:
```suggestion
  # fetch hashes by running `print-hashes.sh 1.45.0`
```

;)
