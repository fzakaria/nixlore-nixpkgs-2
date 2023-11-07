From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Tue, 07 Nov 2023 01:43:43 +0000
Message-ID: <238331.rc1384244839@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1383173498@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1383173498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1384244839
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -1,9 +1,87 @@
> [...]
> +     else null;
>  
> -rec {
>    doubles = import ./doubles.nix { inherit lib; };
> +
>    parse = import ./parse.nix { inherit lib; };
> +
> +  # uncomment after 23.11 branch-off

Alright, let me know if 1f7f6d396241c54829df4209c383a1aa2062c35a captures this intent correctly.
