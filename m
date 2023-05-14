From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: 2.2.2 -> 3.0.1
Date: Sun, 14 May 2023 13:47:21 +0000
Message-ID: <231301.rc1193150852@nixpkgs.nixlore.dev>
In-Reply-To: <231301.patch.3d6d1d4d6b51@nixpkgs.nixlore.dev>
References: <231301@nixpkgs.nixlore.dev> <231301.patch.3d6d1d4d6b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231301#discussion_r1193150852
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nerd-font-patcher/default.nix b/pkgs/applications/misc/nerd-font-patcher/default.nix
> @@ -1,36 +1,38 @@
> [...]
> -    sha256 = "sha256-boZUd1PM8puc9BTgOwCJpkfk6VMdXLsIyp+fQmW/ZqI=";
> +    sha256 = "sha256-7pI2t9SHv8y8pEVHqbIECt2I9HGdgEKwWFLM3/DCK8g=";
>    };
>  
>    propagatedBuildInputs = with python3Packages; [ fontforge ];
>  
>    format = "other";
> +  nativeBuildInputs = [ unzip ];

not needed when fetchzip is used
