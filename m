From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cypress.tests.example: init, jsonplaceholder: init
Date: Wed, 30 Jun 2021 23:08:58 +0000
Message-ID: <128799.rc661866809@nixpkgs.nixlore.dev>
In-Reply-To: <128799.rc661862794@nixpkgs.nixlore.dev>
References: <128799@nixpkgs.nixlore.dev> <128799.rc661862794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128799#discussion_r661866809
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -1,4 +1,20 @@
> [...]
> +  mesa,
> +  nss,
> +  stdenv,
> +  udev,
> +  unzip,
> +  wrapGAppsHook,
> +  xorg,
> +}:

This works really well. It produces the smallest subsequent diffs and is easy to sort with your editor.
I've seen all sorts of styles in Nixpkgs. Do we have a set of guidelines nowadays?
