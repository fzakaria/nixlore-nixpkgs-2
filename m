From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Tue, 01 Mar 2022 13:55:24 +0000
Message-ID: <157056.rc816788733@nixpkgs.nixlore.dev>
In-Reply-To: <157056.patch.154e97d0b59d@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.patch.154e97d0b59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r816788733
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -1,4 +1,6 @@
> -let lib = import ../../../lib; stdenv-overridable = lib.makeOverridable (
> +lib:

Why is this passed as a positional argument rather than as a regular argument? This seems very non-idiomatic.
