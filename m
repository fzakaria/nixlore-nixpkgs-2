From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Fri, 20 May 2022 09:50:10 +0000
Message-ID: <173218.rc877960696@nixpkgs.nixlore.dev>
In-Reply-To: <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev> <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#discussion_r877960696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
> @@ -114,36 +115,39 @@ let
> [...]
>    buildInputs =
>      [
>        makeWrapper
> +      autoconf
> +      automake
>        libtool
>        unzip
>        nukeReferences

Isn't this all nativeBuildInputs?
