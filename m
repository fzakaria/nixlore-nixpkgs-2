From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 17 Apr 2021 20:36:14 +0000
Message-ID: <119719.rc615301608@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615280437@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615280437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615301608
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile/seafile-server.nix b/pkgs/servers/seafile/seafile-server.nix
> @@ -0,0 +1,54 @@
> [...]
> +, vala, cmake }:
> +
> +let
> +  libevhtp = import ./libevhtp.nix {
> +    inherit stdenv lib fetchFromGitHub cmake libevent;
> +  };
> +  oniguruma =
> +    import ./oniguruma.nix { inherit stdenv lib fetchFromGitHub cmake; };

I removed the extra newline but those files were formatted with nixfmt, am I missing some configuration option to achieve this?
