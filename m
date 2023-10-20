From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebraid: 0.5.0 -> 0.11.0
Date: Fri, 20 Oct 2023 19:23:37 +0000
Message-ID: <257894.rc1367414502@nixpkgs.nixlore.dev>
In-Reply-To: <257894.patch.9079318a9a29@nixpkgs.nixlore.dev>
References: <257894@nixpkgs.nixlore.dev> <257894.patch.9079318a9a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257894#discussion_r1367414502
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/codebraid/default.nix b/pkgs/tools/misc/codebraid/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    rev = "526a223c4fc32c37d6c5c9133524dfa0e1811ca4";
> -    sha256 = "0qkqaj49k584qzgx9jlsf5vlv4lq7x403s1kig8v87i0kgh55p56";
> +    rev = "v${version}";
> +    hash = "sha256-E9vzGK9ZEVwF+UBpSkdM+hm6vINen/A+LgnnPpc77QQ=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [ bespon ];
> +  propagatedBuildInputs = with python3Packages; [ bespon setuptools ];

`setuptools` should be in `nativeBuildInputs`
