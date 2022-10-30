From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Sun, 30 Oct 2022 23:23:12 +0000
Message-ID: <195371.rc1008944201@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc1002210436@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc1002210436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r1008944201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet/default.nix b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  qtbase,
> +  json_c,
> +  wlroots,
> +  wayqt,
> +  wayland,
> +  pixman
> +}:

> there is no point in _mandating_ one option over the other.

Somehow the current style evolved and keeping somewhat close to that has lots of advantages like making it easier for people to know what style is expected or even allowing treewide changes with some confidence that all occurrences where caught.

> Where it does things differently than what's often used in Nixpkgs, that's usually for good reason, not to be contra.

It usually feels like the focus where on different points and sometimes a little bit like contra.

> it's that there is no commonly-agreed style yet and therefore you shouldn't be mandating any.

The commonly agreed style is the de facto coding standard which uses leading commas.
