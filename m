From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Tue, 01 Mar 2022 15:00:00 +0000
Message-ID: <157056.rc816849386@nixpkgs.nixlore.dev>
In-Reply-To: <157056.rc816788733@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev> <157056.rc816788733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#discussion_r816849386
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -1,4 +1,6 @@
> -let lib = import ../../../lib; stdenv-overridable = lib.makeOverridable (
> +lib:

That file defines an overridable function, so it needs to have access to `lib` before it accepts other arguments
