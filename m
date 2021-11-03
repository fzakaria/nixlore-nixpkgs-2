From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 15:19:29 +0000
Message-ID: <144141.rc742051394@nixpkgs.nixlore.dev>
In-Reply-To: <144141.rc742036373@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev> <144141.rc742036373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#discussion_r742051394
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fscryptctl/legacy.nix b/pkgs/os-specific/linux/fscryptctl/legacy.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>        As fscryptctl is intended for advanced users, you should read the kernel
>        documentation for filesystem encryption before using fscryptctl.
>      '';
> -    inherit (src.meta) homepage;
> +    inherit (src.meta) homepage changelog;

Pebcak? https://github.com/google/fscryptctl/releases/tag/v0.1.0
