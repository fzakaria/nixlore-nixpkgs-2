From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.pygls: 0.13.0 -> 1.0.0, python310Packges.cmake-language-server: 0.1.6 -> unstable-2023-01-08
Date: Wed, 25 Jan 2023 14:14:53 +0000
Message-ID: <211901.rc1086693173@nixpkgs.nixlore.dev>
In-Reply-To: <211901.patch.f15da2b2f93d@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev> <211901.patch.f15da2b2f93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901#discussion_r1086693173
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cmake-language-server/default.nix b/pkgs/development/tools/misc/cmake-language-server/default.nix
> @@ -1,39 +1,35 @@
> [...]
>      repo = pname;
> -    rev = "refs/tags/v${version}";
> -    sha256 = "sha256-B7dhCQo3g2E8+fzyl1RhaYQE6TFoqoLtp9Z7sZcv5xk=";
> +    rev = "60c376a5fda29835060687569cb212350a292116";
> +    hash = "sha256-vNG43sZy2wMetY5mbgxIoei5jCCj1f8vWiovWtwzbPc=";
>    };
>  
> +  PDM_PEP517_SCM_VERSION = "2013.1";

I guess there is a typo here. It should probably say:
```suggestion
  PDM_PEP517_SCM_VERSION = "2023.1";
```
