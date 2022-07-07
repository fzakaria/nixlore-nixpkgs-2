From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 19:53:52 +0000
Message-ID: <177538.rc916232075@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.71cbf3b809b5@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.71cbf3b809b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916232075
X-GitHub-Login: Mindavi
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

Not too sure about this since I don't understand it, but hopefully you do :)
