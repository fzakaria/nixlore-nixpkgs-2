From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: fix dynamic library loading, wrap for cross-compilation
Date: Mon, 24 Aug 2020 09:46:35 +0000
Message-ID: <95692.rc475478162@nixpkgs.nixlore.dev>
In-Reply-To: <95692.patch.78dfacda09e8@nixpkgs.nixlore.dev>
References: <95692@nixpkgs.nixlore.dev> <95692.patch.78dfacda09e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95692#discussion_r475478162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9277,6 +9277,8 @@ in
>    mozart2-binary = callPackage ../development/compilers/mozart/binary.nix { };
>  
>    nim = callPackage ../development/compilers/nim { };
> +  nim-unwrapped = nim.unwrapped;

Do these need to be listed at top-level?
