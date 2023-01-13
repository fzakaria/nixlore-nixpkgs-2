From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tewisay: unstable-2017-04-14 -> unstable-2022-11-04
Date: Fri, 13 Jan 2023 13:01:04 +0000
Message-ID: <207625.rc1069416633@nixpkgs.nixlore.dev>
In-Reply-To: <207625.rc1064053579@nixpkgs.nixlore.dev>
References: <207625@nixpkgs.nixlore.dev> <207625.rc1064053579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207625#discussion_r1069416633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tewisay/default.nix b/pkgs/tools/misc/tewisay/default.nix
> @@ -1,35 +1,40 @@
> [...]
> +    hash = "sha256-E492d8P/Bek9xZlJP+k9xvIJEFtA1YrIB/pogvz3wM4=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  vendorHash = "sha256-WcpRJ31kqWA255zfjuWDj0honJgSGdm4ONx2yOKk7/g=";
>  
> -  goDeps = ./deps.nix;
> +  # Currently hard-coded, will be fixed by developer

Would be nice to link those  in the comment.
