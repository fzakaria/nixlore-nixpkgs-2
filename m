From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sat, 04 Nov 2023 08:47:41 +0000
Message-ID: <238331.rc1382357544@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1382349312@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1382349312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1382357544
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -1,9 +1,85 @@
> [...]
> +     else null;
>  
> -rec {
>    doubles = import ./doubles.nix { inherit lib; };
> +
>    parse = import ./parse.nix { inherit lib; };
> +
> + # uncomment after 23.11 branch-off

653af6ae0869
