From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters: fix condition
Date: Wed, 19 Jul 2023 20:03:31 +0000
Message-ID: <244403.rc1268613031@nixpkgs.nixlore.dev>
In-Reply-To: <244403.patch.29b4a92458d2@nixpkgs.nixlore.dev>
References: <244403@nixpkgs.nixlore.dev> <244403.patch.29b4a92458d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244403#discussion_r1268613031
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -121,9 +121,6 @@ rec {
>      # Apple does not provide a static version of libSystem or crt0.o
>      # So we can’t build static binaries without extensive hacks.
>      ++ lib.optional (!stdenv.hostPlatform.isDarwin) makeStaticBinaries
> -
> -    # Glibc doesn’t come with static runtimes by default.

https://github.com/NixOS/nixpkgs/pull/134923#discussion_r693082882
