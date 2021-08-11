From: "brechtcs" <brechtcs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add new mod_authn_* modules
Date: Wed, 11 Aug 2021 17:15:43 +0000
Message-ID: <133427.rc687025240@nixpkgs.nixlore.dev>
In-Reply-To: <133427.rc686336430@nixpkgs.nixlore.dev>
References: <133427@nixpkgs.nixlore.dev> <133427.rc686336430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133427#discussion_r687025240
X-GitHub-Login: brechtcs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -69,6 +69,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.lighttpd.net/";
>      license = lib.licenses.bsd3;
>      platforms = platforms.linux ++ platforms.darwin;
> -    maintainers = [ maintainers.bjornfor ];
> +    maintainers = [ maintainers.bjornfor maintainers.brecht ];

Done
