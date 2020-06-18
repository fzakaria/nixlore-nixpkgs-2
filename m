From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: more no-op exp cleanup
Date: Thu, 18 Jun 2020 00:01:28 +0000
Message-ID: <90368.rc441896847@nixpkgs.nixlore.dev>
In-Reply-To: <90368.rc441516827@nixpkgs.nixlore.dev>
References: <90368@nixpkgs.nixlore.dev> <90368.rc441516827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90368#discussion_r441896847
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -42,7 +42,7 @@ let
>      pname = "anki-manual";
>      inherit version;
>      src = fetchFromGitHub {
> -      owner = "dae";
> +      owner = "ankitects";

https://github.com/dae/ankidocs is a URL redirect to https://github.com/ankitects/anki-docs now, so it is a no-op.  

I can change the `sha256` to garbage and nix will re-fetch and tell me the same hash.  Am I missing something?
