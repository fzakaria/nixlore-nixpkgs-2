From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assaultcube: 1.2.0.2 -> 1.3.0.2
Date: Tue, 26 Apr 2022 11:15:52 +0000
Message-ID: <169975.rc858589740@nixpkgs.nixlore.dev>
In-Reply-To: <169975.patch.ab968d7dd0df@nixpkgs.nixlore.dev>
References: <169975@nixpkgs.nixlore.dev> <169975.patch.ab968d7dd0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169975#discussion_r858589740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
> @@ -1,27 +1,50 @@
> [...]
> +  , file
> +  , client ? true, server ? true
> +}:
>  
>  stdenv.mkDerivation rec {
>  
>    # master branch has legacy (1.2.0.2) protocol 1201 and gcc 6 fix.
>    pname = "assaultcube";

```suggestion
stdenv.mkDerivation rec {
  pname = "assaultcube";
```
