From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Tue, 10 Dec 2024 12:34:09 +0000
Message-ID: <244062.rc1878017698@nixpkgs.nixlore.dev>
In-Reply-To: <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1878017698
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-unwrapped/package.nix b/pkgs/by-name/ba/bambu-unwrapped/package.nix
> @@ -0,0 +1,361 @@
> [...]
> +  gmpxx,
> +  buddy,
> +  bash,
> +  git,
> +  # 32bit Clang with a supported major version
> +  clangFrontends ? [ pkgsi686Linux.llvmPackages_16 ],
> +  # 32bit GCC with a supported major version
> +  gccFrontends ? [ pkgsi686Linux.gcc8 ],

GCC 8 was removed recently: #357657
