From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: remove patch
Date: Wed, 20 Oct 2021 12:01:09 +0000
Message-ID: <142265.rc732700876@nixpkgs.nixlore.dev>
In-Reply-To: <142265.rc732432338@nixpkgs.nixlore.dev>
References: <142265@nixpkgs.nixlore.dev> <142265.rc732432338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142265#discussion_r732700876
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -1,7 +1,7 @@
>  { lib
> -, stdenv
> -, fetchFromGitHub
>  , rustPlatform
> +, fetchFromGitHub
> +, stdenv

> [Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)
