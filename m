From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tewisay: unstable-2017-04-14 -> unstable-2022-11-04
Date: Sat, 07 Jan 2023 22:23:20 +0000
Message-ID: <207625.rc1064053651@nixpkgs.nixlore.dev>
In-Reply-To: <207625.rc1064053579@nixpkgs.nixlore.dev>
References: <207625@nixpkgs.nixlore.dev> <207625.rc1064053579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207625#discussion_r1064053651
X-GitHub-Login: Madouura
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

https://github.com/raymond-w-ko/tewisay/blob/caa5b0131dda868f656716d2107f02d04d1048d4/main.go#L138
I've been making a habit of searching for ``/usr`` and other hard-codes recently.
