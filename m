From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clutter: enable wayland compositor
Date: Mon, 25 Oct 2021 18:00:13 +0000
Message-ID: <142214.rc735837424@nixpkgs.nixlore.dev>
In-Reply-To: <142214.patch.1fdb4371091e@nixpkgs.nixlore.dev>
References: <142214@nixpkgs.nixlore.dev> <142214.patch.1fdb4371091e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142214#discussion_r735837424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clutter/default.nix b/pkgs/development/libraries/clutter/default.nix
> @@ -38,25 +78,24 @@ stdenv.mkDerivation rec {
> [...]
> -         portable, and dynamic graphical user interfaces.  It is a core part
> -         of MeeGo, and is supported by the open source community.  Its
> -         development is sponsored by Intel.
> +    longDescription = ''
> +      Clutter is free software library for creating fast, compelling,
> +       portable, and dynamic graphical user interfaces.  It is a core part
> +       of MeeGo, and is supported by the open source community.  Its
> +       development is sponsored by Intel.

This is misaligned (7 spaces). Though maybe we should drop this altogether – MeeGo is dead and so is Intel’s sponsorship. And the blurb does not really give any interesting info.
