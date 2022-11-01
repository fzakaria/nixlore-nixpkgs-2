From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.authlib: 1.0.1 -> 1.1.0
Date: Tue, 01 Nov 2022 23:26:42 +0000
Message-ID: <198906.rc1010991819@nixpkgs.nixlore.dev>
In-Reply-To: <198906.rc1010405061@nixpkgs.nixlore.dev>
References: <198906@nixpkgs.nixlore.dev> <198906.rc1010405061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198906#discussion_r1010991819
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
> @@ -1,35 +1,68 @@
> [...]
> +    cryptography
> +    requests
> +  ];
>  
> -  checkInputs = [ mock pytest ];
> +  checkInputs = [
> +    cachelib
> +    django

Thanks, removed.
