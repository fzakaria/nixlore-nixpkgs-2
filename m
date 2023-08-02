From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Wed, 02 Aug 2023 20:29:05 +0000
Message-ID: <244727.rc1282388651@nixpkgs.nixlore.dev>
In-Reply-To: <244727.patch.3ed8d9b547c3@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev> <244727.patch.3ed8d9b547c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#discussion_r1282388651
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -8,6 +8,7 @@
>  , llvmPackages_9
>  , lib
>  , buildPackages
> +, applyPatches

needs to be dropped
