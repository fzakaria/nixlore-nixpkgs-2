From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:38:01 +0000
Message-ID: <108562.rc558776594@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558617246@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558617246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558776594
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/wrap-octave.nix b/pkgs/development/interpreters/octave/wrap-octave.nix
> @@ -0,0 +1,18 @@
> +{ lib
> +, octave
> +, makeSetupHook
> +, makeWrapper
> +}:
> +
> +with lib;

No, it wasn't. It was a left-over after reading through and copying a combination of Lua's and Python's `wrap-lang.nix` files. It has been removed.
