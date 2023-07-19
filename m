From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix cross
Date: Wed, 19 Jul 2023 01:02:20 +0000
Message-ID: <244252.rc1267427803@nixpkgs.nixlore.dev>
In-Reply-To: <244252.patch.81217587e6cd@nixpkgs.nixlore.dev>
References: <244252@nixpkgs.nixlore.dev> <244252.patch.81217587e6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244252#discussion_r1267427803
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -21,16 +22,22 @@ let
>          nvim-client luv coxpcall busted luafilesystem penlight inspect
>        ]
>      ));
> +  neovimLuaEnvFB = lua.luaOnBuild.withPackages(ps:

Before merge will have to take a better look at if both of these env's are needed.
