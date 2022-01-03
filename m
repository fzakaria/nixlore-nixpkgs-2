From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: init at 1.1.0
Date: Mon, 03 Jan 2022 02:41:51 +0000
Message-ID: <150431.rc777279627@nixpkgs.nixlore.dev>
In-Reply-To: <150431.patch.62c344c7a28b@nixpkgs.nixlore.dev>
References: <150431@nixpkgs.nixlore.dev> <150431.patch.62c344c7a28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150431#discussion_r777279627
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/comma/default.nix b/pkgs/tools/package-management/comma/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "support-nix-2.4.patch";
> +      url = "https://github.com/nix-community/comma/commit/ca8998f4377afcab5904b29ea88fe329716535c8.patch";
> +      sha256 = "sha256-e8ic2swpUNLEQ/uBQx9vD7FEBw6aloZ5mPexcsf9oFw=";
> +    })
> +  ];

not needed anymore as i merged PRs in the comma repo. i also tagged a new release
