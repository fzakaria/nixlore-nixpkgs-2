From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: more no-op exp cleanup
Date: Thu, 18 Jun 2020 09:44:25 +0000
Message-ID: <90368.rc442103264@nixpkgs.nixlore.dev>
In-Reply-To: <90368.rc441516827@nixpkgs.nixlore.dev>
References: <90368@nixpkgs.nixlore.dev> <90368.rc441516827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90368#discussion_r442103264
X-GitHub-Login: Profpatsch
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

Yeah, please put it in a different commit explaining that.
