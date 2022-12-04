From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: 12.22.0 -> 12.25.0
Date: Sun, 04 Dec 2022 12:17:47 +0000
Message-ID: <204466.rc1038960724@nixpkgs.nixlore.dev>
In-Reply-To: <204466.patch.19759744324a@nixpkgs.nixlore.dev>
References: <204466@nixpkgs.nixlore.dev> <204466.patch.19759744324a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204466#discussion_r1038960724
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oh-my-posh/default.nix b/pkgs/development/tools/oh-my-posh/default.nix
> @@ -1,25 +1,39 @@
> [...]
> +  ];
>  
> -  tags = [ "netgo" "osusergo" "static_build" ];
> +  tags = [
> +    "netgo"
> +    "osusergo"
> +    "static_build"
> +  ];

can we wait for a semantic change to these fields before we fix them up?
