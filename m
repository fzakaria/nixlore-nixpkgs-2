From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 12 Oct 2021 20:19:23 +0000
Message-ID: <126990.rc727467942@nixpkgs.nixlore.dev>
In-Reply-To: <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r727467942
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +      url = "https://github.com/intel/linux-sgx/commit/e5929083f8161a8e7404afc0577936003fbb9d0b.patch";
> +      sha256 = "12bgs9rxlq82hn5prl9qz2r4mwypink8hzdz4cki4k4cmkw961f5";
> +    })
> +  ];
> +
> +  dontConfigure = true;
> +
> +  # SDK built with stackprotector produces broken encalves which crash at runtime

s/encalves/enclaves
