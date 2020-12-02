From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build from source
Date: Wed, 02 Dec 2020 02:37:40 +0000
Message-ID: <105636.rc533856730@nixpkgs.nixlore.dev>
In-Reply-To: <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
References: <105636@nixpkgs.nixlore.dev> <105636.patch.03e502e6de6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105636#discussion_r533856730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2184,7 +2184,11 @@ in
>  
>    gh-ost = callPackage ../tools/misc/gh-ost { };
>  
> -  ghidra-bin = callPackage ../tools/security/ghidra { };
> +  ghidra = callPackage ../tools/security/ghidra {
> +    jdk = jdk11;

Does it make any difference when you overwrite this at runtime? If not this can be removed.
