From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Mon, 01 Feb 2021 03:14:01 +0000
Message-ID: <107440.rc567541835@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc567463848@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc567463848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r567541835
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,44 @@
> +{ stdenvNoCC, elixir, hex, rebar, rebar3, cacert, git }:
> +
> +{ name, version, sha256, src, mixEnv ? "prod", debug ? false, meta ? { } }:

The first set of arguments is for the "fetcher" and the second is for the dependency set to be fetched. This is the same pattern used by every other builder and fetcher expression in beam-modules.
