From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus: init at 3.4.3
Date: Tue, 29 Aug 2023 22:40:25 +0000
Message-ID: <170919.rc1309419083@nixpkgs.nixlore.dev>
In-Reply-To: <170919.patch.978daf89ebf9@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev> <170919.patch.978daf89ebf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919#discussion_r1309419083
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/cyrus/default.nix b/pkgs/servers/mail/cyrus/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, withSQLite ? true, sqlite
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cyrus";
> +  version = "3.4.3";
> +
> +  src = fetchurl {

Why not `fetchFromGitHub`?
