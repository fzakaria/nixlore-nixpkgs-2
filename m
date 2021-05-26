From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Wed, 26 May 2021 09:39:05 +0000
Message-ID: <124210.rc639564248@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642422@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r639564248
X-GitHub-Login: sternenseemann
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

What about a `bozohttpdMinimal` top level attribute with all optional features disabled by default? This way the “testing this still builds” concern should be alleviated a bit.
