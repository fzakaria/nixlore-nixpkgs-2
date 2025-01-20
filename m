From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Mon, 20 Jan 2025 17:52:29 +0000
Message-ID: <167220.rc1922725180@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc1414745810@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc1414745810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r1922725180
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +    glibcLocales
> +    libxcrypt
> +    icu
> +    openssl
> +    util-linux
> +  ];
> +
> +  # The version number is generated using git-describe

I have patched the CMake mechanisms not to use Git at all and just bake in the commit reference directly into the code.
