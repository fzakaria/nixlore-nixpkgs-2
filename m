From: "caarlos0" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosemd-lsp: init at 0.1.0
Date: Fri, 07 Apr 2023 01:48:33 +0000
Message-ID: <223488.rc1160376995@nixpkgs.nixlore.dev>
In-Reply-To: <223488.rc1160366650@nixpkgs.nixlore.dev>
References: <223488@nixpkgs.nixlore.dev> <223488.rc1160366650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223488#discussion_r1160376995
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23074,6 +23074,8 @@ with pkgs;
>      buildPythonApplication click future six;
>    };
>  
> +  proselint-lsp = callPackage ../development/tools/misc/proselint-lsp {};

that is what happens when you do 5 things at the same time, fixed, sorry about it, and thanks for pointing it out 🙏
