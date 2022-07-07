From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Shell updates
Date: Thu, 07 Jul 2022 04:35:17 +0000
Message-ID: <180418.rc915450120@nixpkgs.nixlore.dev>
In-Reply-To: <180418.patch.fa844907f345@nixpkgs.nixlore.dev>
References: <180418@nixpkgs.nixlore.dev> <180418.patch.fa844907f345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180418#discussion_r915450120
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/oh-my-fish/default.nix b/pkgs/shells/fish/oh-my-fish/default.nix
> @@ -2,26 +2,24 @@
> [...]
>  , fish
> -, bash
>  , runtimeShell
>  , writeShellScript
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Is the function version of mkDerivation here used for some specific reason? I don't see oh-my-fish used with any special overrides elsewhere in nixpkgs, so curious about the change.
