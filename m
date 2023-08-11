From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipx: remove from python3Packages
Date: Fri, 11 Aug 2023 15:36:39 +0000
Message-ID: <246699.rc1291516508@nixpkgs.nixlore.dev>
In-Reply-To: <246699.rc1291170321@nixpkgs.nixlore.dev>
References: <246699@nixpkgs.nixlore.dev> <246699.rc1291170321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246699#discussion_r1291516508
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -220,6 +220,7 @@ mapAliases ({
>    pdfposter = throw "pdfposter was promoted to a top-level attribute"; # Added 2023-06-29
>    pdfminer = pdfminer-six; # added 2022-05-25
>    pep257 = pydocstyle; # added 2022-04-12
> +  pipx = throw "pipx was promoted to a top-level attribute"; # added 2023-08-01

That may be misleading because the python version won't be the same
