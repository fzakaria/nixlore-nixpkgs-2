From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Wed, 28 Apr 2021 02:33:45 +0000
Message-ID: <116181.rc621764672@nixpkgs.nixlore.dev>
In-Reply-To: <116181.rc593767671@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.rc593767671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r621764672
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mastodon/default.nix b/pkgs/development/python-modules/mastodon/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, blurhash
> +, decorator
> +, python_magic
> +#, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mastodon";

I don't know what's the name to keep, it's Mastodon.py [on Pypi](https://pypi.org/project/Mastodon.py/) but the import module is `mastodon`. I've settled to `mastodonpy` for now, but let me know if another name is better.
