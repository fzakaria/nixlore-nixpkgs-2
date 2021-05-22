From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Sat, 22 May 2021 02:44:01 +0000
Message-ID: <89084.rc637342908@nixpkgs.nixlore.dev>
In-Reply-To: <89084.rc572461166@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.rc572461166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r637342908
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      sha256 = "1ya4qbc63sb52nzisdapsydrnnpqnjsl5kgxibbr3dxf32474g89";
> +    };
> +    installPhase = "cp -r . $out";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  patchPhase = ''

I had some trouble pushing to this branch, so I made #123954
