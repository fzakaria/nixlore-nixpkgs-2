From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara: 4.3.1 -> 4.3.2
Date: Thu, 15 Jun 2023 07:00:54 +0000
Message-ID: <237503.rc1230531572@nixpkgs.nixlore.dev>
In-Reply-To: <237503.rc1230474581@nixpkgs.nixlore.dev>
References: <237503@nixpkgs.nixlore.dev> <237503.rc1230474581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237503#discussion_r1230531572
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
> @@ -1,29 +1,34 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-Q+Q52W/MhurG3x0CIr0nv31qc4bdaLDk9AGGpMxKOcI=";
> +    repo = finalAttrs.pname;
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-TmMHn/Zi/ZyJGHobEg9r1uLWu7e+8XJPwCvnUhQlD6I=";
>    };
>  
> +  withCrypto = true ;

@fabaff ^^ 

I'll merge when all the feedback will be solved
