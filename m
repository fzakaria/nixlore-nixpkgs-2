From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Zoned Storage libraries + helper executables
Date: Sun, 04 Sep 2022 14:18:48 +0000
Message-ID: <189672.rc962321826@nixpkgs.nixlore.dev>
In-Reply-To: <189672.rc962309344@nixpkgs.nixlore.dev>
References: <189672@nixpkgs.nixlore.dev> <189672.rc962309344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189672#discussion_r962321826
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    chmod +x doc/kernel-doc-check
> +    patchShebangs .
> +  '';
> +
> +  doCheck = true;

https://github.com/NixOS/nixpkgs/blob/5518e6aba11f50f0953fa21c7ad6a283c4741b95/pkgs/stdenv/generic/make-derivation.nix#L121
