From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 17:15:08 +0000
Message-ID: <100085.rc502811590@nixpkgs.nixlore.dev>
In-Reply-To: <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502811590
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    (fetchpatch {
> +      name = "c-path-fixes.patch";
> +      url = "https://github.com/jtojnar/miranda/commit/aea0a118a802a0da6029b781f7cfd388224263cf.patch";
> +      sha256 = "1z3giv8fzc35a23ga9ahz9d1fbvya67kavnb8h4rv2icbzr5j5gd";
> +    })
> +  ];
> +
> +  buildFlags = [ "all" ];

This should be default.
