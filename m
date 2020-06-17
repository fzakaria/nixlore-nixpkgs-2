From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: more no-op exp cleanup
Date: Wed, 17 Jun 2020 21:36:48 +0000
Message-ID: <90368.rc441848362@nixpkgs.nixlore.dev>
In-Reply-To: <90368.rc441516827@nixpkgs.nixlore.dev>
References: <90368@nixpkgs.nixlore.dev> <90368.rc441516827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90368#discussion_r441848362
X-GitHub-Login: Ekleog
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

This being said, it looks like ankisrs.net now points to the ankitects repo, so IMO this is not a problem (even though it doesn't match the commit name). (Also, the build will probably not be affected, as the reference and hash stay the same)
