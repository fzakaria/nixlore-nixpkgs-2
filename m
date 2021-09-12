From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.34 -> 0.3.35
Date: Sun, 12 Sep 2021 15:54:49 +0000
Message-ID: <137533.rc706857218@nixpkgs.nixlore.dev>
In-Reply-To: <137533.patch.044da009d172@nixpkgs.nixlore.dev>
References: <137533@nixpkgs.nixlore.dev> <137533.patch.044da009d172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137533#discussion_r706857218
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -125,7 +128,7 @@ let
>  
>      mesonFlags = [
>        "-Ddocs=enabled"
> -      "-Dman=disabled" # we don't have xmltoman
> +      "-Dman=enabled"

This line can be dropped, we enable autofeatures by default.
