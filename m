From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Wed, 05 May 2021 17:02:02 +0000
Message-ID: <121583.rc626744389@nixpkgs.nixlore.dev>
In-Reply-To: <121583.r651618869@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.r651618869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r626744389
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -51,6 +67,12 @@ else
>      CODE=$(command -v code)
>  fi
>  
> +if test -n "$2" && test "$2" "--no-use-openvsx"; then

Equal sign is missing: `test "$2" = "--no-use-openvsx"`; Check for errors here.
