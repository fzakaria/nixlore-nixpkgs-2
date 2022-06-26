From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Sun, 26 Jun 2022 07:02:28 +0000
Message-ID: <178807.rc906766908@nixpkgs.nixlore.dev>
In-Reply-To: <178807.rc906712701@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev> <178807.rc906712701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#discussion_r906766908
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -9,27 +10,21 @@
> [...]
>      repo = "CLI11";
>      rev = "v${version}";
> -    sha256 = "0hbch0vk8irgmiaxnfqlqys65v1770rxxdfn3d23m2vqyjh0j9l6";
> +    sha256 = "sha256-emTIaoUyTINbAAn9tw1r3zLTQt58N8A1zoP+0y41yKo=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ cmake catch2 ];

Catch2 is needed to build the tests. I am a nix beginner so i can't say that I am sure where to put such dependencies.
