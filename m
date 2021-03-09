From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnd: 0.12.0 -> 0.12.1
Date: Tue, 09 Mar 2021 20:50:20 +0000
Message-ID: <115610.rc590709549@nixpkgs.nixlore.dev>
In-Reply-To: <115610.patch.8507365de32a@nixpkgs.nixlore.dev>
References: <115610@nixpkgs.nixlore.dev> <115610.patch.8507365de32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115610#discussion_r590709549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lnd.nix b/pkgs/applications/blockchains/lnd.nix
> @@ -1,12 +1,12 @@
> [...]
>  
>  buildGoModule rec {
>    pname = "lnd";
> -  version = "0.12.0-beta";
> +  version = "0.12.1-beta";
>  
>    src = fetchFromGitHub {
>      owner = "lightningnetwork";

You forgot to update the hash.
