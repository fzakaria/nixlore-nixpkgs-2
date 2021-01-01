From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Fri, 01 Jan 2021 21:34:48 +0000
Message-ID: <108164.rc550809528@nixpkgs.nixlore.dev>
In-Reply-To: <108164.rc550809369@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev> <108164.rc550809369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#discussion_r550809528
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, bison
> +, flex
> +, openssl
> +, sqlite
> +, lksctp-tools
> +}:
> +
> +stdenv.mkDerivation rec {

Started referencing `pname` in `src` and we will probably reference `version` once things stabilize as well.
