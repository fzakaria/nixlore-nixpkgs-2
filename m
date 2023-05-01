From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: remove cf-private alias
Date: Mon, 01 May 2023 15:47:25 +0000
Message-ID: <229314.rc1181671221@nixpkgs.nixlore.dev>
In-Reply-To: <229314.patch.b2eb5c816f6e@nixpkgs.nixlore.dev>
References: <229314@nixpkgs.nixlore.dev> <229314.patch.b2eb5c816f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229314#discussion_r1181671221
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lobster/default.nix b/pkgs/development/compilers/lobster/default.nix
> @@ -1,6 +1,5 @@
>  { lib, stdenv
>  , fetchFromGitHub
> -, unstableGitUpdater

This was unused in the derivation so I removed it as general cleanup.
