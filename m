From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.19.3
Date: Tue, 02 Aug 2022 14:47:44 +0000
Message-ID: <184488.rc935691160@nixpkgs.nixlore.dev>
In-Reply-To: <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
References: <184488@nixpkgs.nixlore.dev> <184488.patch.1d8269b74bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184488#discussion_r935691160
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    # see comment at the top about our version of capstone
> +    "-DUSE_SYSTEM_CAPSTONE=OFF"
> +    "-DUSE_SYSTEM_CURL=ON"
> +    "-DUSE_SYSTEM_FMT=ON"
> +    "-DUSE_SYSTEM_LLVM=ON"
> +    "-DUSE_SYSTEM_NLOHMANN_JSON=ON"
> +    "-DUSE_SYSTEM_YARA=ON"
> +  ];

should [extra dirs](https://github.com/WerWolv/ImHex/blob/f1c61f44c607c28e12bb70c6a27059ed388514d8/cmake/modules/PostprocessBundle.cmake#L38) be updated or patched for nix?
