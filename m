From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-git-helper: 1.1.0 -> 1.1.1
Date: Sat, 16 Jan 2021 19:29:47 +0000
Message-ID: <108513.rc559016514@nixpkgs.nixlore.dev>
In-Reply-To: <108513.patch.15bbb7deecf4@nixpkgs.nixlore.dev>
References: <108513@nixpkgs.nixlore.dev> <108513.patch.15bbb7deecf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108513#discussion_r559016514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix b/pkgs/applications/version-management/git-and-tools/pass-git-helper/default.nix
> @@ -1,18 +1,18 @@
> [...]
>      rev    = "v${version}";
> -    sha256 = "18nvwlp0w4aqj268wly60rnjzqw2d8jl0hbs6bkwp3hpzzz5g6yd";
> +    sha256 = "sha256-GdsFPpBdoEaOCmdKxw5xTuFOcGFH94w5q/lV891lCUs=";
>    };
>  
>    propagatedBuildInputs = [ pyxdg ];
> -  checkInputs = [ pytest ];
> +  checkInputs = [ pytest pytest-mock ];

It might be worth it to move pytestCheckHook.
