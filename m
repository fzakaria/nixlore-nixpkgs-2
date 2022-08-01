From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond-unstable: init at 2.23.11
Date: Mon, 01 Aug 2022 19:43:43 +0000
Message-ID: <184327.rc934857510@nixpkgs.nixlore.dev>
In-Reply-To: <184327.rc934852225@nixpkgs.nixlore.dev>
References: <184327@nixpkgs.nixlore.dev> <184327.rc934852225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184327#discussion_r934857510
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/unstable.nix b/pkgs/misc/lilypond/unstable.nix
> @@ -0,0 +1,17 @@
> [...]
> +let
> +
> +  version = "2.23.11";
> +
> +in
> +
> +(lilypond.override {
> +  inherit guile;

Looks like no: https://github.com/NixOS/nixpkgs/pull/182614#discussion_r933495425
