From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Mon, 24 May 2021 10:37:18 +0000
Message-ID: <124210.rc637851937@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642422@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r637851937
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, userSupport ? true
> +, cgiSupport ? true
> +, dirIndexSupport ? true
> +, dynamicContentSupport ? true
> +, sslSupport ? true
> +, luaSupport ? true
> +, lua
> +, htpasswdSupport ? true

We could, and I'm enabling them all by default, but I figured if the upstream developer exposes and supports these knobs, it's easy enough for us to do so as well.
