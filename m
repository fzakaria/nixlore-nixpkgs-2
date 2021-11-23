From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Tue, 23 Nov 2021 11:28:10 +0000
Message-ID: <147107.rc755032864@nixpkgs.nixlore.dev>
In-Reply-To: <147107.patch.fd41185d862e@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev> <147107.patch.fd41185d862e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#discussion_r755032864
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -118,6 +119,8 @@ let
>          unzip
>          which
>          xz
> +        # HACK: this shouldn't be here

It truly shouldn't :D
