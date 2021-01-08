From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-git-helper: 1.1.0 -> 1.1.1
Date: Fri, 08 Jan 2021 09:16:16 +0000
Message-ID: <108513.rc553827443@nixpkgs.nixlore.dev>
In-Reply-To: <108513.patch.15bbb7deecf4@nixpkgs.nixlore.dev>
References: <108513@nixpkgs.nixlore.dev> <108513.patch.15bbb7deecf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108513#discussion_r553827443
X-GitHub-Login: bbjubjub2494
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
> +  checkInputs = [ pytest, pytest-mock ];

```suggestion
  checkInputs = [ pytest pytest-mock ];
```
As you can tell from the CI, lists are not comma-separated in Nix.
