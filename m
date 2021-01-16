From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.*: add meta
Date: Sat, 16 Jan 2021 18:02:05 +0000
Message-ID: <109553.rc558986461@nixpkgs.nixlore.dev>
In-Reply-To: <109553.rc558983586@nixpkgs.nixlore.dev>
References: <109553@nixpkgs.nixlore.dev> <109553.rc558983586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109553#discussion_r558986461
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -31,6 +36,11 @@ let
>              */
>              elm-format = justStaticExecutables (overrideCabal (self.callPackage ./packages/elm-format.nix {}) (drv: {
>                jailbreak = true;
> +
> +              description = "elm-format formats Elm source code according to a standard set of rules based on the official Elm Style Guide";

I was thinking about this one myself.
