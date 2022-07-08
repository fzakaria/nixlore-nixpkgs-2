From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Fri, 08 Jul 2022 00:24:45 +0000
Message-ID: <177538.rc916368091@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc916232075@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc916232075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916368091
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/setup-hook.sh b/pkgs/development/libraries/gobject-introspection/setup-hook.sh
> @@ -10,7 +10,7 @@ make_gobject_introspection_find_gir_files() {
>      fi
>  }
>  
> -addEnvHooks "$hostOffset" make_gobject_introspection_find_gir_files
> +addEnvHooks "$targetOffset" make_gobject_introspection_find_gir_files

@Ericson2314 also had it in his PR https://github.com/NixOS/nixpkgs/pull/88222/files#diff-c0d47b1d6e8a614ceb2b7083f7ebc37d288cbfc1fac81ec83ccde8a94718eb8c
