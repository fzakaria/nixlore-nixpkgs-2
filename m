From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.15.1 -> 3.16.0
Date: Fri, 21 May 2021 17:59:48 +0000
Message-ID: <123906.rc637106228@nixpkgs.nixlore.dev>
In-Reply-To: <123906.patch.76ec84f790e3@nixpkgs.nixlore.dev>
References: <123906@nixpkgs.nixlore.dev> <123906.patch.76ec84f790e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123906#discussion_r637106228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -16,19 +16,12 @@ let
> [...]
> +      sha256 = "1yqvm37l5rn5dyg4sc2hv47930s2524qrdpnjwy3zqa27r7k5n36";
>      };
>  
>      buildInputs = [ erlang ];
>  
> -    patches = [
> -      # TODO: remove this on next rebar3 release
> -      (fetchpatch {

Please remove the unused fetchpatch from inputs.
