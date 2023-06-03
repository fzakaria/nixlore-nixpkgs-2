From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2023.4.0 -> 2023.5.0
Date: Sat, 03 Jun 2023 14:22:55 +0000
Message-ID: <235756.rc1215562424@nixpkgs.nixlore.dev>
In-Reply-To: <235756.patch.11111141795f@nixpkgs.nixlore.dev>
References: <235756@nixpkgs.nixlore.dev> <235756.patch.11111141795f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235756#discussion_r1215562424
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -27,29 +27,23 @@ let
> [...]
>  
> -    patches = [
> -      # Bump electron to 24 and node to 18
> -      (fetchpatch {
> -        url = "https://github.com/bitwarden/clients/pull/5205.patch";
> -        hash = "sha256-sKSrh8RHXtxGczyZScjTeiGZgTZCQ7f45ULj/j9cp6M=";
> -      })
> -    ];

Can remove the `fetchpatch` param to the fn now.
