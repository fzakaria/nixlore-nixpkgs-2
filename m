From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parsers
Date: Thu, 20 Apr 2023 15:15:07 +0000
Message-ID: <227159.rc1172745850@nixpkgs.nixlore.dev>
In-Reply-To: <227159.patch.79a85d3ce548@nixpkgs.nixlore.dev>
References: <227159@nixpkgs.nixlore.dev> <227159.patch.79a85d3ce548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227159#discussion_r1172745850
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/update-treesitter-parsers.py b/pkgs/applications/editors/neovim/update-treesitter-parsers.py
> @@ -0,0 +1,46 @@
> [...]
> +        "-A",
> +        "neovim-unwrapped.src",
> +        "--no-out-link",
> +    ],
> +    text=True,
> +).strip()
> +
> +for line in open(f"{src}/cmake.deps/CMakeLists.txt"):

a comment for potential other reviewers, neovim may soon put the versions in a .json file easier to parse.
