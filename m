From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: 0.7.0 -> 0.8.0
Date: Wed, 05 Oct 2022 15:13:45 +0000
Message-ID: <189102.rc988046615@nixpkgs.nixlore.dev>
In-Reply-To: <189102.rc987336942@nixpkgs.nixlore.dev>
References: <189102@nixpkgs.nixlore.dev> <189102.rc987336942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189102#discussion_r988046615
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -1,17 +1,33 @@
> [...]
>  
>  buildGoModule rec {
>    pname = "wander";
> -  version = "0.7.0";
> +  version = "0.8.0";
> +
> +  # wander embeds commitSHA into version information
> +  commitSHA = "94e61b57f353b7b28abf9c9d088319a2d98ecbfa";

I have removed it, but had to patch `wander` (unset commitSHA would panic at startup)
