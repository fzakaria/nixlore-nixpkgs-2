From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.8 -> 0.8.1
Date: Sat, 30 Apr 2022 21:37:16 +0000
Message-ID: <170530.rc862398366@nixpkgs.nixlore.dev>
In-Reply-To: <170530.rc859986995@nixpkgs.nixlore.dev>
References: <170530@nixpkgs.nixlore.dev> <170530.rc859986995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170530#discussion_r862398366
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
> @@ -1,21 +1,22 @@
> [...]
> -    sha256 = "sha256-wsb2pOF8Y+cFHHSkDSJngTyWeLKCtFNK/mm+usyo+0k=";
> +    sha256 = "sha256-4z3tos/sQUCL5UAcvqHzIzwoxo1fCGldNpmKsCXKJDs=";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ glfw capstone ]
> +  buildInputs = [ glfw capstone dbus ]

Good catch!
