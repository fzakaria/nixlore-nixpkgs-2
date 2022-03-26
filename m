From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography-vectors: normalise attr name
Date: Sat, 26 Mar 2022 16:25:55 +0000
Message-ID: <165380.rc835782514@nixpkgs.nixlore.dev>
In-Reply-To: <165380.patch.8df794979125@nixpkgs.nixlore.dev>
References: <165380@nixpkgs.nixlore.dev> <165380.patch.8df794979125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165380#discussion_r835782514
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/cryptography/default.nix b/pkgs/development/python2-modules/cryptography/default.nix
> @@ -18,6 +19,9 @@
>  , enum34
>  }:
>  
> +let
> +  cryptography-vectors = callPackage ./vectors.nix { };

Looks like it's `../cryptography-vectors` in this case (CI failure).
