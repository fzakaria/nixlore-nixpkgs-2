From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Mon, 17 May 2021 10:16:14 +0000
Message-ID: <122287.rc633407812@nixpkgs.nixlore.dev>
In-Reply-To: <122287.rc633219107@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev> <122287.rc633219107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#discussion_r633407812
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    mastodon-gems = bundlerEnv {
>      name = "${pname}-gems-${version}";
>      inherit version;
> -    ruby = ruby_2_7;

Mh I reran the `update.sh` Script. Also manually added `--ruby=ruby_3_0` to its bundix execution with no change.

I have practically no idea about the Ruby ecosystem though.
