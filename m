From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypandoc: 1.5.0 -> 1.6.3
Date: Fri, 09 Jul 2021 19:59:41 +0000
Message-ID: <129653.rc667183126@nixpkgs.nixlore.dev>
In-Reply-To: <129653.rc666290787@nixpkgs.nixlore.dev>
References: <129653@nixpkgs.nixlore.dev> <129653.rc666290787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129653#discussion_r667183126
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -4,22 +4,22 @@
> [...]
>        pandoc = "${lib.getBin pandoc}/bin/pandoc";
> +      pandocVersion = pandoc.version;
>      })
>      ./skip-tests.patch
> -    ./new-pandoc-headings.patch
>    ];
>  
>    checkInputs = [

done
