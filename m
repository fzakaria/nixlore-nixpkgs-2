From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Wed, 18 Jan 2023 07:25:36 +0000
Message-ID: <181787.rc1073173099@nixpkgs.nixlore.dev>
In-Reply-To: <181787.rc1027241795@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.rc1027241795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1073173099
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/watchman/default.nix b/pkgs/development/tools/watchman/default.nix
> @@ -1,46 +1,86 @@
> [...]
> +  };
>  
>    meta = with lib; {
>      description = "Watches files and takes action when they change";
>      homepage    = "https://facebook.github.io/watchman";
> -    maintainers = with maintainers; [ cstrahan ];
> +    maintainers = with maintainers; [ cstrahan kylesferrazza ];
>      platforms   = with platforms; linux ++ darwin;

Fixed, in multiple locations
